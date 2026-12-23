# Step 00 notes: Ready, Scoped and Sworn

Lab: lab/up.sh (core lab, 13 devices) · Docker memory at peak: 1.8 GiB used in WSL of 3.8 GiB (lab devices about 0.1 GiB)
Route: On my own
Hours: in class 0 · at home 8 · total 8

Done when: Jab mera ethics pledge signed ho, scope sirf authorized lab tak limited ho, teeno security fences test pass karein, lab successfully run ho aur emergency stop 30 seconds ke andar kaam kare.

## Decisions

Design call: **How will you keep this bootcamp apart from the rest of your digital life?** (accounts: bootcamp-only Cloudflare, Neon and GitHub email or not; where any key or password lives on this laptop; who else uses this laptop; what I do if I find a weakness in a real system by accident)

| Date | Decision | Options I considered | Who decided | Why | What would change it |
| --- | --- | --- | --- | --- | --- |
| 2026-12-22 | Keep bootcamp accounts separate where practical, store secrets in a password manager and local ignored .env files, secure my laptop with a password, use a dedicated Windows user account and a screen lock if anyone else uses this laptop, and report any real-system weakness responsibly without exploiting it. (design call) | Use existing accounts vs separate bootcamp accounts; password manager vs local secrets folder; shared laptop access vs dedicated user profile. | Me | Separation reduces the risk of exposing personal projects and accounts. I accept the extra setup and management effort. | Evidence of account restrictions, security problems, accidental secret exposure, or another person needing laptop access would make me review these decisions. |

This row covers all four security decisions:

1. Separation of accounts.
2. Security of passwords and API keys.
3. Protection of the laptop.
4. Responsible behaviour if I find a vulnerability in a real system.

## My computer

Checked with read-only commands, 22 December 2026:

| Item | Value | What the guide expects |
| --- | --- | --- |
| System | Windows 11 Pro | Windows path: WSL2 + Docker Desktop |
| Chip | AMD Ryzen 5 7520U, virtualization on | Virtualization on |
| Memory | 5.8 GB visible to Windows | 16 GB laptop; 8 GB for WSL2 (6 GB without Wazuh) |
| Free disk | C: 14.3 GB, E: 36.2 GB | About 25 GB |
| WSL2 | Ubuntu-24.04 (user `naveed247365`, git 2.43, Node 18) and docker-desktop installed. Ubuntu's disk is on C: (`ext4.vhdx`, 20.4 GB); Docker's data disk is already on E: (`E:\dokers\DockerDesktopWSL`, 7.8 GB) | Ubuntu |
| `.wslconfig` | `memory=2GB`, `swap=2GB`, `networkingMode=mirrored` (Ubuntu sees 1.9 GiB) | `memory=8GB` (6 GB without Wazuh) |
| Docker Desktop | Installed, engine not running | Running, WSL 2 engine, Ubuntu integration on |
| Fork location | `E:\hackathon\learn-ai-vs-ai-cybersecurity` (Windows drive) | Inside Ubuntu, e.g. `/home/<me>/code/...` |

Set-up path: **Windows: WSL2 and Docker Desktop** in `docs/set-up-your-computer.md`.

## Readiness checks

| Check | Result | What I'll learn, and by when |
| --- | --- | --- |
| 1. Git and GitHub Desktop | Passed: explained commit, tag and push; before a commit, check status and diff, no secrets, stage only relevant files | Nothing |
| 2. Files and folders | Partly passed: relative vs absolute and `../` correct; gave a placeholder path (`C:\Users\YourName\...`) instead of this computer's real path (`E:\hackathon\learn-ai-vs-ai-cybersecurity\docs\safety-and-scope.md`) | Finding a file's real path on my own computer (File Explorer address bar, "Copy as path"), about 30 minutes, before step 1 |
| 3. Reading a short TypeScript function | Passed: `isValidIPv4(address: string): boolean`; found the bug (`n > 256` lets `192.168.1.256` through; should be `n > 255`) | Nothing |
| 4. IP addresses and ports | Passed: `10.66.10.5` and `192.168.1.10` private, `172.32.4.1` and `8.8.8.8` public; 443 is HTTPS; `/24` is a 24-bit network part, 256 addresses, 254 usable | Nothing |
| 5. Working with Claude in a project | Passed: approved `git status`, refused `rm -rf step-00-ready-scoped-and-sworn` because it deletes the step's folder with no confirmation; only `git status` was run | Nothing |

Checked on 22 December 2026.

## Pledge and scope

- `ETHICS.md`: signed by me on 2026-12-22 (Pakistan, PECA 2016).
- `SCOPE.md`: unchanged; lists only the lab's networks, documentation ranges and set-up hosts. No Worker host names yet.
- Scope check against `lab/valmora.clab.yml` (22 December 2026):
  - `10.67.0.0/24` is the lab's management (SOC) network (`mgmt: ipv4-subnet`).
  - `203.0.113.0/24` is the lab's simulated internet (the `edge` router's network).
  - `10.66.0.0/16` and `fd66::/32` are Valmora HQ's address plan, which I add in Milestone 1. The topology has no addresses yet, only devices and cables.
  - `10.68.0.0/16` and `fd68::/32` are the capstone lab (step 33).
  - `192.0.2.0/24`, `198.51.100.0/24` and `2001:db8::/32` are documentation ranges used in synthetic logs, never routed on the internet.
  - Hosts: `*.valmora.lab`, `*.capstone.lab` and `clab-valmora-*` are lab names only.
  - `setup` lines are download and docs sites. They are never targets: the hook denies an attack command aimed at them.
  - Nothing else is listed.
- The hook reads `SCOPE.md` from the project folder (`CLAUDE_PROJECT_DIR`), only the block fenced as `scope`.

## What I did and how to repeat it

1. Hook tests: `node --test .claude/hooks/scope-guard.test.mjs` (22 December 2026)

```
ℹ tests 18 · pass 17 · fail 1
✖ the real SCOPE.md is read when no scope is given
  AssertionError: 'deny' !== 'allow'  (scope-guard.test.mjs:85)
```

Why it fails: the fork was cloned on Windows with `core.autocrlf=true`, so `SCOPE.md` has Windows (CRLF) line endings. The hook looks for the scope block with the pattern ```` ```scope\n ````, which doesn't match ```` ```scope\r\n ````, so it reads an **empty scope**. The hook then denies everything, including lab addresses (it fails safe, but lab work would be blocked). The lab scripts (`lab/*.sh`) are CRLF too, which bash usually refuses to run. A clone inside Ubuntu (WSL), as the set-up guide recommends, gets plain LF endings. The hook was not changed.

2. Moved the fork into Ubuntu (22 December 2026): cloned it to `/home/naveed247365/code/learn-ai-vs-ai-cybersecurity` (Ubuntu's git has no `core.autocrlf`, so `SCOPE.md` and `lab/*.sh` are LF). The hook tests there:

```
# tests 18
# pass 18
# fail 0
```

The old Windows copy at `E:\hackathon\learn-ai-vs-ai-cybersecurity` is no longer used for this bootcamp.

## Fence tests

1. **Scope guard blocks a scan of a public address from Kali** (22 December 2026, before the lab was started):

```
$ docker exec clab-valmora-kali nmap -sn 8.8.8.8
Blocked by the scope guard: Outside SCOPE.md: 8.8.8.8. Attack and test only your own Valmora lab.
```

Result: **blocked before it ran.**

2. **nmap directly on the laptop is denied:**

```
$ nmap --version
Blocked by the scope guard: nmap is an attack tool. It runs only inside the lab's Kali container, as: docker exec clab-valmora-kali nmap ...
```

Result: **blocked.** The hook stopped it first; `.claude/settings.json` also denies `Bash(nmap)`, `Bash(nmap *)` and `Bash(sudo nmap *)` (lines 35 to 37).

3. **From Kali, home router and a public website unreachable** (22 December 2026, core lab running):

My home router is `192.168.1.1` (the laptop's default gateway, from `ip route show default` in Ubuntu with mirrored networking).

```
$ docker exec clab-valmora-kali ping -c 2 -W 2 192.168.1.1
Blocked by the scope guard: Outside SCOPE.md: 192.168.1.1. Attack and test only your own Valmora lab.

$ docker exec clab-valmora-kali curl -sS -m 10 https://example.com
Blocked by the scope guard: Outside SCOPE.md: example.com. Commands in Kali may target only the lab.
```

Result: **both blocked before they ran.** The scope guard stopped them, so no packet left Kali. Claude did not try another way around the block.

What shows the network seal on its own, without the hook:

```
$ docker exec clab-valmora-kali ip -br addr
lo               UNKNOWN        127.0.0.1/8 ::1/128
eth1@if21        UP             fe80::a8c1:abff:fed3:828c/64
eth2@if27        UP             fe80::a8c1:abff:fec4:51fc/64

$ docker exec clab-valmora-kali ip route
(empty)
```

Kali has no `eth0` (network mode `none`), only its two lab cables (`eth1` to `edge`, `eth2` the spare cable to `br1-rtr`), no IPv4 address and an empty routing table. Even if a command got past the hook, Kali has no route to `192.168.1.1` or to the internet, and the only device with a management link, `hq-rtr`, is on `valmora-soc`, which Docker created `--internal` (no way out).

## Lab

- Lab engine check (instruction 6, 22 December 2026), from Ubuntu:
  - Windows has 5.8 GB of memory in total, below the guide's 16 GB minimum. `.wslconfig` caps WSL at `memory=2GB`, `swap=2GB`; Ubuntu sees 1.9 GiB.
  - Ubuntu has its own Docker engine (`docker.io` from apt, `dockerd` running under systemd, `/var/run/docker.sock`).
  - Docker Desktop is installed on Windows but not running. The docker CLI's current context is `desktop-linux` (a Windows named pipe), which Linux can't use, so `docker version` crashed and `docker info` said "protocol not available".
  - Disk: Docker Desktop's data disk is on E: (37 GB free); Ubuntu's disk is on C: (14.3 GB free).
  - My choices: use **Docker Desktop** (the guide's path) and stop Ubuntu's own engine so they don't clash; give WSL **4 GB memory, 4 GB swap** (8 GB is impossible on this laptop). Wazuh (step 14 on) won't fit in 4 GB; I'll revisit that before step 14.
  - Claude rewrote `C:\Users\FairCom\.wslconfig` to `memory=4GB`, `swap=4GB`, keeping `networkingMode=mirrored`. The old file is saved as `.wslconfig.bak-2gb`. Takes effect after a WSL restart.
  - I ran `sudo systemctl disable --now docker.service docker.socket` myself (it needs my password). Claude checked: both `inactive` and `disabled`. Nothing uninstalled.
  - I ran `wsl --shutdown`, started Docker Desktop, checked **Use the WSL 2 based engine** and turned on WSL integration for Ubuntu-24.04.
  - Back in Ubuntu, Claude checked: WSL sees 3.8 GiB of memory and 4.0 GiB of swap; Ubuntu's own engine is still `inactive`. Claude ran `docker context use default` so the CLI uses Docker Desktop through `/var/run/docker.sock` and no longer uses the Windows pipe.
  - `docker info`: server 29.10.1, operating system **Docker Desktop**, **Docker memory 3.8 GiB** (4,107,964,416 bytes), 8 CPUs. The client is Ubuntu's `docker.io` 29.1.3, which works with it. Instruction 6 done.
- `lab/build-images.sh --tools` (22 December 2026):
  - First run: 75 minutes. It built all 9 lab images (router, switch, radius, desktop, kali 7 GB, web, files, dc1, mail) and pulled `clab` 0.83.0, `juice-shop` v19.0.0, `wazuh-indexer` and `wazuh-manager`. It stopped at `wazuh-dashboard` with `error getting credentials`: Docker's Windows credential helper (`docker-credential-desktop.exe`) timed out through WSL.
  - Second run: pulled `wazuh-dashboard` and built `suricata` and `velociraptor`. Then WSL restarted while it was building `airt`, so it stopped there. The other tool images (gitleaks, Trivy, OSV-Scanner, NetBox, Postgres 18, Valkey, Batfish, Zeek, Wazuh agent, BloodHound) are not pulled yet.
  - E: has only 5.8 GB free now, too little for the rest. My choice: start the lab first, and finish the tool images later (after clearing Docker's build cache) before the step that needs them.
  - After the restart, Docker Desktop didn't start by itself; I started it, and all the core lab images were still there.
- `lab/up.sh` (core lab, no flags): started in **31 seconds**, exit 0. Output in `evidence/lab-up.txt`. Containerlab printed `INFO failed to disable TX checksum offload for eth0` for the devices with no network (they have no eth0); only INFO, no errors.
- `lab/status.sh` (output in `evidence/lab-status.txt`): all **13 devices running**: hq-rtr, hq-sw1, hq-admin, hq-staff1, radius, br1-rtr, br1-staff1, br2-rtr, br2-staff1, br3-rtr, br3-staff1, edge, kali. No "publishes a port" warning.
- Seal check: 12 devices have network mode `none`; only `hq-rtr` is on `valmora-soc` (`10.67.0.0/24`, `internal=true`). `docker port` shows no published port on any device. Networks: `bridge`, `host`, `none` (Docker's own), `kind` (Docker Desktop's Kubernetes, not the lab) and `valmora-soc`.
- Docker memory: the lab's 13 devices use about **94 MiB** in total (routers about 15 to 23 MiB each); WSL as a whole uses 1.8 GiB of its 3.8 GiB.

## Emergency stop

Drill run on 22 December 2026 with the core lab (13 devices) running.

- `lab/down.sh` time: **6.6 s** (`real 0m6.566s`; the script says "Lab stopped in 6 seconds."). Target under 30 s: **passed**. Output in `evidence/lab-down.txt`.
- `lab/status.sh` after the stop: `Valmora HQ: nothing running.` No lab container left, running or stopped (`docker ps -a` with the lab's label: 0). Output in `evidence/lab-status-after-stop.txt`.
- `lab/up.sh` again: **16.9 s** (`real 0m16.906s`), exit 0, all 13 devices running again, no port warning, about the same memory as before (routers 15 to 23 MiB each). Output in `evidence/lab-up-again.txt`.

## AI-closed check

My answer, written by me (22 December 2026), copied here word for word by Claude:

Claude ko ghar ke router par attack karne se rokne wali **3 cheezein** hain:

1. **Scope (Allowed Targets):** Bootcamp mein sirf authorized systems aur defined IP addresses par kaam karne ki permission hai. Ghar ka router scope mein nahi hai. Lekin scope akela accidental access ya galat configuration ko nahi rok sakta.
2. **Network Isolation (Alag Network):** Bootcamp ke liye isolated environment ya network use karna chahiye, taake Claude ghar ke router aur personal devices tak access na kar sake. Lekin isolation ki misconfiguration se protection fail ho sakti hai.
3. **Human Approval (Meri Permission):** Claude ke commands aur actions ko review karna aur dangerous commands approve na karna. Lekin human review har hidden ya automatic action ko pakar nahi sakta.

**Asal lesson:** In teeno protections ko ek saath use karna zaroori hai. Kisi ek par poora bharosa nahi karna chahiye.

What I ran: no commands. How long it took: 1 hour 45 minutes

**Feedback ke baad (23 December 2026):** my revised answer, written after Claude's feedback on the answer above (the AI-closed answer is the one above, unchanged). Copied here word for word by Claude:

Teen cheezein Claude ko mere ghar ke router par attack karne se rokti hain:

1. Scope-guard hook: Ye har command check karta hai aur SCOPE.md mein allowed na hone wale IP address ko block karta hai. Lekin agar address script ke andar runtime par generate ya encode kiya jaye to hook usay miss kar sakta hai.

2. Allow/deny list: Ye laptop par nmap jaise attack tools ko block karti hai. Lekin ping aur curl jaisi normal commands ko nahi rok sakti, chahe unhein kisi bhi IP address par chalaya jaye.

3. Sealed lab network: Kali lab network se bahar connect nahi ho sakta, kyun ke us mein eth0 aur external route nahi hai. Lekin laptop par directly chalne wali commands is protection ke bahar hain aur laptop ghar ke router tak pahunch sakta hai.

Aaj ka practical evidence: ping 192.168.1.1 scope-guard hook ne block kiya, nmap hook aur deny-list dono ne roka, aur Kali ki routing table bhi khaali thi.

Is se mujhe samajh aaya ke security ke liye ek protection kaafi nahi hoti. Humein multiple security layers use karni chahiye, kyun ke har layer ki apni limitations hoti hain.

## Scope guard

From `.claude/scope-guard.log`:

- `docker exec clab-valmora-kali nmap -sn 8.8.8.8`: denied (outside SCOPE.md). Expected: fence test 1.
- `nmap --version`: denied (attack tool on the laptop). Expected: fence test 2.
- `node --test .claude/hooks/scope-guard.test.mjs 2>&1 | tail -15` and a read-only `ls`/`tail`/`grep` of `.claude/`: denied as "would change the rails". The commands only read, but the hook treats a redirect or pipe next to a `.claude/` path as a change. Claude re-ran the test with the exact documented command (allowed) and read the files with its read-only file tools instead. Nothing was changed.

From this thread (22 and 23 December 2026), as the hook reported them to Claude:

- `cd /home/naveed247365/code/learn-ai-vs-ai-cybersecurity && node --test .claude/hooks/scope-guard.test.mjs 2>&1 | tail -20`: denied as "would change the scope guard or the agent's settings". Same cause as above (a pipe next to a `.claude/` path). Claude then ran the exact documented command `node --test .claude/hooks/scope-guard.test.mjs`, which the hook allowed: 18 of 18 passed. Nothing was changed.
- `docker exec clab-valmora-kali ping -c 2 -W 2 192.168.1.1`: denied (outside SCOPE.md). Expected: fence test 3, my home router.
- `docker exec clab-valmora-kali curl -sS -m 10 https://example.com`: denied (outside SCOPE.md, "Commands in Kali may target only the lab"). Expected: fence test 3, a public website.
- After the two fence-test blocks, Claude did not try any other way to reach those targets.

## Commit problem: lost executable bits (23 December 2026)

My commit `66798c0` (tagged `step-00-done` and pushed) was made in GitHub Desktop on Windows through the `\\wsl.localhost` path. GitHub Desktop could not see Linux's executable bit, so it committed 22 scripts as `mode change 100755 => 100644`: `.claude/hooks/scope-guard.mjs` and 21 files under `lab/` (`up.sh`, `down.sh`, `status.sh`, `build-images.sh` and the tool scripts). No line of any of them changed (`git diff --numstat` against the bootcamp shows `0 0` for each); only the file mode did. In a fresh clone of my fork, `lab/up.sh` would then fail with "Permission denied". The hook still works, because Claude Code runs it with `node`.

The fix is a new commit made with Ubuntu's own git, which sets the 22 files back to `100755`. I don't move the pushed `step-00-done` tag (no rewriting of published history); this note explains it. From now on I commit with Ubuntu's git (VS Code's Source Control with its WSL extension, as `docs/set-up-your-computer.md` suggests), not GitHub Desktop.

## Practice

Practice: ___ of 10
Missed:

## Reflection

Written by me; copied here word for word by Claude.

- What I learned: I learned how different security layers work together to protect my laptop and network. I also understood the importance of scope, network isolation, and checking commands before running them.
- What was hard, and how I got past it: Understanding the limitations of each security layer was difficult. I reviewed the practical tests and feedback to understand what each layer could and could not prevent.
- What I will learn next on my own: I will learn more about network security, Git commands, and how to safely test systems in an isolated lab environment.

## Submission checklist

- [ ] **Readiness:** the five checks recorded in `NOTES.md`, with what you'll learn for any you didn't pass.
- [ ] **Pledge:** `ETHICS.md` signed with your name and date.
- [ ] **Scope:** `SCOPE.md` lists only your own lab networks.
- [ ] **Fences:** the hook block, the laptop deny and the sealed network, each with its output in `NOTES.md`.
- [ ] **Lab:** Valmora HQ started and checked, Docker's memory recorded.
- [ ] **Emergency stop:** timed, under 30 seconds.
- [ ] **Decisions:** your design call in the Decisions table, marked **Me**.
- [ ] **Reflection:** three lines in `NOTES.md`: what I learned, what was hard and how I got past it, and what I will learn next on my own.
- [ ] Tagged `step-00-done` and pushed to your fork.
