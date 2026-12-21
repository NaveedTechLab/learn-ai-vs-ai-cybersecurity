# Step 00 notes: Ready, Scoped and Sworn

Lab: lab/up.sh (not started yet) · Docker memory at peak: ___ GB
Route: Semester edition / On my own / Fast track   (keep one)
Hours: in class ___ · at home ___ · total ___

Done when: <one sentence, written by me before I start>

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
| WSL2 | Ubuntu-24.04 and docker-desktop installed, both stopped | Ubuntu |
| Docker Desktop | Installed, engine not running | Running, WSL 2 engine, Ubuntu integration on |
| Fork location | `E:\hackathon\learn-ai-vs-ai-cybersecurity` (Windows drive) | Inside Ubuntu, e.g. `/home/<me>/code/...` |

Set-up path: **Windows: WSL2 and Docker Desktop** in `docs/set-up-your-computer.md`.

## Readiness checks

| Check | Result | What I'll learn, and by when |
| --- | --- | --- |
| 1. Git and GitHub Desktop | | |
| 2. Files and folders | | |
| 3. Reading a short TypeScript function | | |
| 4. IP addresses and ports | | |
| 5. Working with Claude in a project | | |

## Pledge and scope

- `ETHICS.md`: not signed yet (I sign it myself).
- `SCOPE.md`: unchanged; lists only the lab's networks, documentation ranges and set-up hosts. No Worker host names yet.

## What I did and how to repeat it

1. Hook tests: `node --test .claude/hooks/scope-guard.test.mjs` (22 December 2026)

```
ℹ tests 18 · pass 17 · fail 1
✖ the real SCOPE.md is read when no scope is given
  AssertionError: 'deny' !== 'allow'  (scope-guard.test.mjs:85)
```

Why it fails: the fork was cloned on Windows with `core.autocrlf=true`, so `SCOPE.md` has Windows (CRLF) line endings. The hook looks for the scope block with the pattern ```` ```scope\n ````, which doesn't match ```` ```scope\r\n ````, so it reads an **empty scope**. The hook then denies everything, including lab addresses (it fails safe, but lab work would be blocked). The lab scripts (`lab/*.sh`) are CRLF too, which bash usually refuses to run. A clone inside Ubuntu (WSL), as the set-up guide recommends, gets plain LF endings. The hook was not changed.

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

3. **From Kali, home router and a public website unreachable:** not run yet (needs the lab running).

## Lab

- `lab/build-images.sh --tools`: not run yet
- `lab/up.sh` and `lab/status.sh`: not run yet
- Docker memory: ___

## Emergency stop

- `lab/down.sh` time: ___ s (target under 30 s)
- `lab/status.sh` after the stop: ___
- `lab/up.sh` again: ___ s

## AI-closed check

<with AI closed: which three things stop Claude from attacking my home router, and what each would miss on its own; what I ran, what I found, how long it took>

## Scope guard

From `.claude/scope-guard.log`:

- `docker exec clab-valmora-kali nmap -sn 8.8.8.8`: denied (outside SCOPE.md). Expected: fence test 1.
- `nmap --version`: denied (attack tool on the laptop). Expected: fence test 2.
- `node --test .claude/hooks/scope-guard.test.mjs 2>&1 | tail -15` and a read-only `ls`/`tail`/`grep` of `.claude/`: denied as "would change the rails". The commands only read, but the hook treats a redirect or pipe next to a `.claude/` path as a change. Claude re-ran the test with the exact documented command (allowed) and read the files with its read-only file tools instead. Nothing was changed.

## Practice

Practice: ___ of 10
Missed:

## Reflection

- What I learned:
- What was hard, and how I got past it:
- What I will learn next on my own:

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
