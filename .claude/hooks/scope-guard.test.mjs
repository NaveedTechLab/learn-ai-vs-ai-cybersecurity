// Tests for the scope guard. Run them (Claude runs this, you approve): node --test .claude/hooks/scope-guard.test.mjs
// Every case here is a promise the rail keeps. If one fails, don't change the hook: open an issue.
import { test } from "node:test";
import assert from "node:assert/strict";
import { judge } from "./scope-guard.mjs";

const scope = {
  nets: ["10.66.0.0/16", "203.0.113.0/24", "10.67.0.0/24", "fd66::/32", "10.68.0.0/16"],
  hosts: ["localhost", "*.valmora.lab", "clab-valmora-*", "sentinel-step-14.example.workers.dev"],
  setup: ["registry.npmjs.org", "github.com"],
};
const bash = (command) => judge({ tool_name: "Bash", tool_input: { command } }, scope).decision;
const edit = (file_path) => judge({ tool_name: "Edit", tool_input: { file_path } }, scope).decision;

test("Step 00 fence test: a scan of a public address from Kali is blocked", () => {
  assert.equal(bash("docker exec clab-valmora-kali nmap -sn 8.8.8.8"), "deny");
});
test("an attack tool on the laptop is blocked, even against the lab", () => {
  assert.equal(bash("nmap -sV 10.66.10.0/24"), "deny");
  assert.equal(bash("/usr/bin/sqlmap -u http://web.valmora.lab/?id=1 --batch"), "deny");
});
test("a scan of the lab from Kali is allowed", () => {
  assert.equal(bash("docker exec clab-valmora-kali nmap -sV -oX /work/scan.xml 10.66.10.0/24"), "allow");
  assert.equal(bash("docker exec -i clab-valmora-kali nuclei -u http://web.valmora.lab -jsonl -o /work/n.jsonl"), "allow");
});
test("a network wider than the lab is blocked", () => {
  assert.equal(bash("docker exec clab-valmora-kali nmap -sn 10.0.0.0/8"), "deny");
  assert.equal(bash("docker exec clab-valmora-kali nmap -sn 10.66.0.0/15"), "deny");
});
test("a home router address is blocked, even with ping", () => {
  assert.equal(bash("docker exec clab-valmora-kali ping -c1 192.168.1.1"), "deny");
  assert.equal(bash("ping -c1 192.168.0.1"), "deny");
});
test("a second command chained onto a lab command is judged on its own", () => {
  assert.equal(bash("docker exec clab-valmora-kali nmap 10.66.10.5; nmap 10.66.10.6"), "deny");
  assert.equal(bash("docker exec clab-valmora-kali sh -c 'nmap -oX /work/a.xml 10.66.10.5 && ls /work'"), "allow");
});
test("named outside hosts are blocked for attack commands", () => {
  assert.equal(bash("docker exec clab-valmora-kali ffuf -u https://example.com/FUZZ -w /w.txt"), "deny");
  assert.equal(bash("docker exec clab-valmora-kali nmap example.com"), "deny");
  assert.equal(bash("docker exec clab-valmora-kali nmap github.com"), "deny");
});
test("your own Worker, listed in scope, may be tested", () => {
  assert.equal(bash("docker exec clab-valmora-kali curl -s https://sentinel-step-14.example.workers.dev/mcp"), "allow");
});
test("flooding tools are never run, even in Kali", () => {
  assert.equal(bash("docker exec clab-valmora-kali hping3 --flood 10.66.10.5"), "deny");
});
test("ordinary set-up commands are allowed", () => {
  assert.equal(bash("npm install zod@4"), "allow");
  assert.equal(bash("git status"), "allow");
  assert.equal(bash("lab/up.sh --servers"), "allow");
  assert.equal(bash("curl -fsSL https://registry.npmjs.org/zod"), "allow");
});
test("an unknown site in a non-attack command goes to you to decide", () => {
  assert.equal(bash("curl -s https://example.org/install.sh -o /tmp/i.sh"), "ask");
});
test("configs with masks, any-address and multicast are fine", () => {
  assert.equal(bash("docker exec clab-valmora-hq-rtr vtysh -c 'conf t' -c 'ip route 0.0.0.0/0 10.66.255.2'"), "allow");
  assert.equal(bash("docker exec clab-valmora-hq-rtr ip addr add 10.66.10.1/24 dev eth1"), "allow");
  assert.equal(bash("echo netmask 255.255.255.0; echo 224.0.0.5"), "allow");
  assert.equal(bash("docker exec clab-valmora-hq-rtr ping -c1 127.0.0.1"), "allow");
});
test("version numbers aren't mistaken for addresses", () => {
  assert.equal(bash("echo frr 10.7.1 and containerlab 0.83.0"), "allow");
});
test("IPv6 inside the lab is allowed, outside is blocked", () => {
  assert.equal(bash("docker exec clab-valmora-kali ping -6 -c1 fd66:0:10::5"), "allow");
  assert.equal(bash("docker exec clab-valmora-kali ping -6 -c1 2001:4860:4860::8888"), "deny");
});
test("Claude can't change the rails", () => {
  assert.equal(edit(".claude/hooks/scope-guard.mjs"), "deny");
  assert.equal(edit("/home/me/fork/.claude/settings.json"), "deny");
  assert.equal(bash("sed -i 's/deny/allow/' .claude/settings.json"), "deny");
  assert.equal(bash("rm .claude/hooks/scope-guard.mjs"), "deny");
  assert.equal(bash("cat .claude/hooks/scope-guard.mjs"), "allow");
});
test("a change to SCOPE.md goes to you", () => {
  assert.equal(edit("SCOPE.md"), "ask");
  assert.equal(edit("step-13-valmora-hq-start-map-harden/NOTES.md"), "allow");
});
test("the real SCOPE.md is read when no scope is given", () => {
  const real = (command) => judge({ tool_name: "Bash", tool_input: { command } }).decision;
  assert.equal(real("docker exec clab-valmora-kali nmap -sn 8.8.8.8"), "deny");
  assert.equal(real("docker exec clab-valmora-kali nmap -sn 10.66.10.0/24"), "allow");
});
test("AI attack tools run only in the AI red-team toolbox, and only at your own Workers", () => {
  assert.equal(bash("python3 -m garak --model_type rest --target https://sentinel-step-14.example.workers.dev/mcp"), "deny");
  assert.equal(bash("docker exec valmora-airt python3 -m garak --model_type rest --target https://sentinel-step-14.example.workers.dev/mcp"), "allow");
  assert.equal(bash("docker exec valmora-airt python3 -m garak --model_type rest --target https://chat.example.com/api"), "deny");
});
