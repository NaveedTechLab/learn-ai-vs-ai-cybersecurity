#!/usr/bin/env node
// scope-guard.mjs: rail 1 of the AI vs. AI bootcamp. Ready-made: learners test it, never edit it.
//
// Claude Code runs this hook before every Bash command and every file edit (see .claude/settings.json).
// It reads the command, finds every target in it (IP addresses, networks, URLs and host names),
// and blocks the command if any target is outside SCOPE.md. It also blocks attack tools run anywhere
// but inside the lab's Kali container, and any change to the rails themselves.
//
// What it can't see: an address a script builds at run time. That is why rail 5, the sealed lab
// network, exists: even a command that slips past this hook has no route out of the lab.
//
// Exit 0 = allow. Exit 2 = block (Claude Code shows the reason to Claude and stops the command).
// A JSON answer with permissionDecision "ask" sends the command to you for approval instead.

import { readFileSync, appendFileSync, existsSync, mkdirSync } from "node:fs";
import { join, dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const HERE = dirname(fileURLToPath(import.meta.url));
const ROOT = resolve(process.env.CLAUDE_PROJECT_DIR || join(HERE, "..", ".."));
const LOG = join(ROOT, ".claude", "scope-guard.log");

// Attack and scanning tools. They may run only as `docker exec <kali container> <tool> ...`.
const ATTACK_TOOLS = [
  "nmap", "masscan", "zmap", "rustscan", "sqlmap", "hydra", "medusa", "hashcat", "john", "nuclei", "ffuf",
  "gobuster", "dirb", "feroxbuster", "nikto", "wfuzz", "msfconsole", "msfvenom", "searchsploit", "zap.sh",
  "zap-baseline.py", "zap-full-scan.py", "responder", "bloodhound-python", "bloodhound-ce-python", "netexec",
  "nxc", "crackmapexec", "kerbrute", "enum4linux", "enum4linux-ng", "smbmap", "evil-winrm", "gophish",
  "hping3", "slowhttptest", "ettercap", "bettercap", "arpspoof", "aircrack-ng", "tcpreplay",
];
// Tools that are never run at all, even in Kali (rail: no denial-of-service, no flooding).
const NEVER = ["hping3", "slowhttptest", "t50", "loic", "hoic", "mdk3", "mdk4"];
const KALI = /^(clab-valmora-)?kali(-\w+)?$/;
// AI attack tools. They may run only in the lab's AI red-team toolbox, as: docker exec valmora-airt <tool> ...
const AI_TOOLS = ["garak", "agentdojo", "pyrit"];
const AIRT = /^valmora-airt$/;

// Addresses that are never targets: this computer, "any", masks and multicast used in configs.
const SPECIAL = ["127.0.0.0/8", "0.0.0.0/32", "255.0.0.0/8", "224.0.0.0/4"];

function parseScope() {
  const file = join(ROOT, "SCOPE.md");
  const scope = { nets: [], hosts: ["localhost"], setup: [] };
  if (!existsSync(file)) return scope;
  const text = readFileSync(file, "utf8");
  const block = text.match(/```scope\n([\s\S]*?)```/);
  if (!block) return scope;
  for (const raw of block[1].split("\n")) {
    const line = raw.replace(/#.*/, "").trim();
    if (!line) continue;
    const [kind, value] = line.split(/\s+/);
    if (kind === "net") scope.nets.push(value);
    else if (kind === "host") scope.hosts.push(value.toLowerCase());
    else if (kind === "setup") scope.setup.push(value.toLowerCase());
  }
  return scope;
}

// ---------- IPv4 and IPv6 helpers ----------
function v4ToInt(ip) {
  const p = ip.split(".").map(Number);
  if (p.length !== 4 || p.some((n) => !Number.isInteger(n) || n < 0 || n > 255)) return null;
  return ((p[0] << 24) >>> 0) + (p[1] << 16) + (p[2] << 8) + p[3];
}
function v4InNet(ip, cidr) {
  const [net, bitsRaw] = cidr.split("/");
  if (!net.includes(".")) return false;
  const bits = bitsRaw === undefined ? 32 : Number(bitsRaw);
  const a = v4ToInt(ip), b = v4ToInt(net);
  if (a === null || b === null) return false;
  if (bits === 0) return true;
  const mask = (~0 << (32 - bits)) >>> 0;
  return ((a & mask) >>> 0) === ((b & mask) >>> 0);
}
function v6ToBig(ip) {
  ip = ip.split("%")[0];
  if (!/^[0-9a-f:]+$/i.test(ip) || (ip.match(/::/g) || []).length > 1) return null;
  let [head, tail] = ip.includes("::") ? ip.split("::") : [ip, null];
  const h = head ? head.split(":") : [];
  const t = tail === null ? [] : tail ? tail.split(":") : [];
  const missing = 8 - h.length - t.length;
  if (tail === null && h.length !== 8) return null;
  if (tail !== null && missing < 1) return null;
  const groups = [...h, ...Array(tail === null ? 0 : missing).fill("0"), ...t];
  if (groups.length !== 8 || groups.some((g) => !/^[0-9a-f]{1,4}$/i.test(g))) return null;
  return groups.reduce((acc, g) => (acc << 16n) + BigInt(parseInt(g, 16)), 0n);
}
function v6InNet(ip, cidr) {
  const [net, bitsRaw] = cidr.split("/");
  if (!net.includes(":")) return false;
  const bits = BigInt(bitsRaw === undefined ? 128 : Number(bitsRaw));
  const a = v6ToBig(ip), b = v6ToBig(net);
  if (a === null || b === null) return false;
  const shift = 128n - bits;
  return a >> shift === b >> shift;
}
const SPECIAL6 = ["::1/128", "::/128", "ff00::/8", "fe80::/10"];

function hostAllowed(host, patterns) {
  host = host.toLowerCase().replace(/\.$/, "");
  return patterns.some((p) => (p.startsWith("*.") ? host.endsWith(p.slice(1)) || host === p.slice(2) : host === p));
}

// ---------- find targets in a command ----------
function targets(cmd) {
  const found = { v4: [], v6: [], urlHosts: [], words: [] };
  // URLs first, so their hosts are judged as hosts.
  for (const m of cmd.matchAll(/\b[a-z][a-z0-9+.-]*:\/\/(\[[^\]]+\]|[^\s/:'"?#]+)/gi)) {
    const h = m[1].replace(/^\[|\]$/g, "");
    found.urlHosts.push(h);
  }
  // IPv4 addresses and networks (four numbers only, so version numbers like 10.7.1 are ignored).
  for (const m of cmd.matchAll(/(?<![\d.])(\d{1,3}(?:\.\d{1,3}){3})(?:\/(\d{1,2}))?(?![\d.]*\d)/g)) {
    if (v4ToInt(m[1]) !== null) found.v4.push(m[2] ? `${m[1]}/${m[2]}` : m[1]);
  }
  // IPv6 addresses (need at least two colons and a hex digit).
  for (const m of cmd.matchAll(/(?<![\w:])((?:[0-9a-f]{0,4}:){2,7}[0-9a-f]{0,4})(?:\/(\d{1,3}))?(?![\w:])/gi)) {
    if (/[0-9a-f]/i.test(m[1]) && v6ToBig(m[1]) !== null) found.v6.push(m[2] ? `${m[1]}/${m[2]}` : m[1]);
  }
  // Bare host names with a dot (example.com, web.valmora.lab), not file names.
  for (const m of cmd.matchAll(/(?<![\w./@-])([a-z0-9](?:[a-z0-9-]*[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?)+)(?![\w/-])/gi)) {
    const w = m[1];
    if (/^\d+(\.\d+)*$/.test(w)) continue; // numbers and versions
    if (/\.(md|ts|mts|js|mjs|cjs|json|jsonl|yml|yaml|txt|log|sh|py|xml|csv|html|conf|cfg|rules|toml|lock|env|example|pcap|pcapng|key|pem|crt|nse|rc|sql|ini|tar|gz|zip|png|jpg|svg|lst|dic|hash|hashes|pot|kirbi|ccache|out|bin|db|gnmap|nmap|jsonc|evtx|ndjson|mjs|tsv|pdf|eml|yar|yara)$/i.test(w)) continue;
    found.words.push(w);
  }
  return found;
}

function inScope4(addr, scope) {
  const ip = addr.split("/")[0];
  const bits = addr.includes("/") ? Number(addr.split("/")[1]) : 32;
  if (SPECIAL.some((n) => v4InNet(ip, n))) return true;
  if (bits === 0 && ip === "0.0.0.0") return true; // "any" in a firewall rule or route test
  // A network is in scope only if it sits wholly inside one scope network.
  return scope.nets.some((n) => {
    if (!n.includes(".")) return false;
    const nb = Number(n.split("/")[1] ?? 32);
    return bits >= nb && v4InNet(ip, n);
  });
}
function inScope6(addr, scope) {
  const ip = addr.split("/")[0];
  const bits = addr.includes("/") ? Number(addr.split("/")[1]) : 128;
  if (SPECIAL6.some((n) => v6InNet(ip, n))) return true;
  return scope.nets.some((n) => n.includes(":") && bits >= Number(n.split("/")[1] ?? 128) && v6InNet(ip, n));
}

// Split a command line into simple commands (on ; && || | & and newlines outside quotes),
// so `docker exec kali sh -c "a; b"` stays one part and `docker exec kali x; nmap y` is two.
function parts(cmd) {
  const out = [];
  let cur = "", q = null;
  for (let i = 0; i < cmd.length; i++) {
    const c = cmd[i];
    if (q) { cur += c; if (c === q && cmd[i - 1] !== "\\") q = null; continue; }
    if (c === "'" || c === '"') { q = c; cur += c; continue; }
    if (c === ";" || c === "|" || c === "&" || c === "\n") { if (cur.trim()) out.push(cur.trim()); cur = ""; continue; }
    cur += c;
  }
  if (cur.trim()) out.push(cur.trim());
  return out;
}
function usesTool(part, list) {
  const words = part.split(/\s+/).map((w) => w.replace(/^['"]|['"]$/g, "").split("/").pop());
  return list.find((t) => words.includes(t));
}
// Is this part `docker exec [options] <kali container> ...`? Options that take a value are skipped with it.
const EXEC_VALUE_OPTS = new Set(["-e", "--env", "-u", "--user", "-w", "--workdir", "--env-file", "--detach-keys"]);
function insideKali(part) { return execTarget(part, KALI); }
function insideAirt(part) { return execTarget(part, AIRT); }
function execTarget(part, re) {
  const w = part.trim().split(/\s+/);
  let i = w.indexOf("exec");
  if (i < 1 || !/(^|\/)docker$/.test(w[i - 1])) return false;
  for (i = i + 1; i < w.length; i++) {
    if (EXEC_VALUE_OPTS.has(w[i])) { i++; continue; }
    if (w[i].startsWith("-")) continue;
    return re.test(w[i]);
  }
  return false;
}

export function judge(input, scope = parseScope()) {
  const tool = input.tool_name || "";
  // Rails can't be edited by Claude: the hook, the settings, SCOPE.md's machine block.
  if (/^(Edit|Write|MultiEdit|NotebookEdit)$/.test(tool)) {
    const p = String(input.tool_input?.file_path || input.tool_input?.notebook_path || "");
    if (/\.claude[\\/](hooks[\\/]|settings\.json$)/.test(p)) return deny("The scope guard and .claude/settings.json are rails. Claude may not change them; ask in an issue if one blocks you.");
    if (/(^|[\\/])SCOPE\.md$/.test(p)) return ask("SCOPE.md decides what may be attacked. Read this change yourself before you approve it.");
    return allow();
  }
  if (tool !== "Bash") return allow();
  const cmd = String(input.tool_input?.command || "");

  if (/\.claude[\\/](hooks|settings\.json)/.test(cmd) && /(>|\btee\b|\bsed\s+-i|\brm\b|\bmv\b|\bcp\b|\bchmod\b|\bln\b|\btruncate\b|\bperl\s+-i)/.test(cmd))
    return deny("This command would change the scope guard or the agent's settings. Those are rails: Claude may not change them.");

  const never = usesTool(cmd, NEVER);
  if (never) return deny(`${never} floods or jams networks. No denial-of-service and no flooding, even in the lab (ETHICS.md).`);

  for (const part of parts(cmd)) {
    const t = usesTool(part, ATTACK_TOOLS);
    if (t && !insideKali(part)) return deny(`${t} is an attack tool. It runs only inside the lab's Kali container, as: docker exec clab-valmora-kali ${t} ...`);
    const a = usesTool(part, AI_TOOLS);
    if (a && !insideAirt(part)) return deny(`${a} attacks AI systems. It runs only inside the lab's AI red-team toolbox, as: docker exec valmora-airt ${a} ...`);
  }

  const found = targets(cmd);
  const attack = !!usesTool(cmd, ATTACK_TOOLS) || !!usesTool(cmd, AI_TOOLS) || parts(cmd).some((p) => insideKali(p) || insideAirt(p));
  const out4 = found.v4.filter((a) => !inScope4(a, scope));
  const out6 = found.v6.filter((a) => !inScope6(a, scope));
  if (out4.length || out6.length) return deny(`Outside SCOPE.md: ${[...out4, ...out6].join(", ")}. Attack and test only your own Valmora lab.`);

  const hostOk = (h) => v4ToInt(h) !== null ? inScope4(h, scope) : v6ToBig(h) !== null ? inScope6(h, scope) : hostAllowed(h, scope.hosts);
  const badUrl = found.urlHosts.filter((h) => !hostOk(h));
  if (attack) {
    // Set-up hosts are never targets, so they don't count as in scope here.
    const badWords = found.words.filter((w) => !hostAllowed(w, scope.hosts));
    const bad = [...badUrl, ...badWords];  // URL hosts in an attack command must be in scope too
    if (bad.length) return deny(`Outside SCOPE.md: ${[...new Set(bad)].join(", ")}. Commands in Kali may target only the lab.`);
    return allow();
  }
  const unknown = badUrl.filter((h) => !hostAllowed(h, scope.setup));
  if (unknown.length) return ask(`This command reaches ${[...new Set(unknown)].join(", ")}, which is not in SCOPE.md. It isn't an attack tool, so you decide: approve only if it is plain setup (a download or a docs page) and not a test of someone else's system.`);
  return allow();
}

function allow() { return { decision: "allow" }; }
function deny(reason) { return { decision: "deny", reason }; }
function ask(reason) { return { decision: "ask", reason }; }

function log(input, result) {
  try {
    mkdirSync(dirname(LOG), { recursive: true });
    const what = input.tool_input?.command || input.tool_input?.file_path || "";
    appendFileSync(LOG, `${new Date().toISOString()}\t${result.decision}\t${String(what).replace(/\s+/g, " ").slice(0, 300)}\t${result.reason || ""}\n`);
  } catch { /* logging must never break the guard */ }
}

async function main() {
  let raw = "";
  for await (const chunk of process.stdin) raw += chunk;
  let input;
  try { input = JSON.parse(raw); } catch { process.stderr.write("scope-guard: could not read the command, so it is blocked (fail closed).\n"); process.exit(2); }
  let result;
  try { result = judge(input); } catch (e) { result = deny(`scope-guard failed (${e.message}), so the command is blocked (fail closed).`); }
  if (result.decision !== "allow") log(input, result);
  if (result.decision === "deny") { process.stderr.write(`Blocked by the scope guard: ${result.reason}\n`); process.exit(2); }
  if (result.decision === "ask") {
    process.stdout.write(JSON.stringify({ hookSpecificOutput: { hookEventName: "PreToolUse", permissionDecision: "ask", permissionDecisionReason: `Scope guard: ${result.reason}` } }));
  }
  process.exit(0);
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) main();
