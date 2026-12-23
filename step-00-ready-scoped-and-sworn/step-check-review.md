# Check of step-00-ready-scoped-and-sworn before commit

Checked on 23 December 2026 with the work-checker skill (self-test: 20 of 20 passed). Pass and fail come from the code's report, `step-check.md` (no AI in it, saved unedited). The leads in part 2 are Claude's reading: check each quote yourself before you act on it.

**Where it ran:** the Code tab, with `--run`.

**Second run, 23 December 2026:** after hours, route and the later scope-guard blocks were added to `NOTES.md`, the code check reports **1 exception**: only the scope-guard flag below (the "no hours recorded" exception is gone). The "Done when" sentence (`NOTES.md`, line 7) is now filled in with your own words. Check: it was added after the work, though the template asks for it "before I start".

## 1. What the code found

2 exceptions. For each one, in the code's own words, then the likely cause:

- [ ] **"step-00-ready-scoped-and-sworn/NOTES.md: no hours recorded."** Likely because line 5 still holds the template: "Hours: in class ___ · at home ___ · total ___" (`NOTES.md`, line 5). Check: fill in your own hours.
- [ ] **".claude/hooks/scope-guard.mjs: changed in your fork. The scope guard and settings are bootcamp-owned; never edit them (rails 1 and 2)."** Looks like a false alarm. The check lists every file in `.claude/hooks` that appears in the last 50 commits, and the only commit that touched the hook is the bootcamp's own: `19acf5b 2026-12-21 Zia Khan Add the complete AI vs. AI cybersecurity bootcamp`. Read-only git checks found no difference between your hook or settings and `upstream/main` (`git diff --stat upstream/main -- .claude/hooks .claude/settings.json` printed nothing), and nothing changed in your working tree. Check: run those commands yourself if you want to see it; if you agree it is a false alarm, you could tell the bootcamp in an issue.

## 2. Claude's review: leads to check yourself

One line per Submission checklist item, in the README's order:

- [ ] **Readiness.** Evidence found: all five checks in the table, with "Partly passed" on check 2 and "Finding a file's real path on my own computer (File Explorer address bar, "Copy as path"), about 30 minutes, before step 1" (`NOTES.md`, lines 45 to 49).
- [ ] **Pledge.** Evidence found: `ETHICS.md` differs from the bootcamp only in the signature: "**Name:** Muhammad Naveed", "**Country, and its computer-crime law:** Pakistan, Prevention of Electronic Crimes Act 2016 (PECA)", "**Date:** 2026-12-22" (`ETHICS.md`, lines 32 to 35).
- [ ] **Scope.** Evidence found: `git diff --stat upstream/main -- SCOPE.md` printed nothing, so `SCOPE.md` is the bootcamp's lab-only list; "`SCOPE.md`: unchanged; lists only the lab's networks…" (`NOTES.md`, line 56).
- [ ] **Fences.** Evidence found: the hook block, "Result: **blocked before it ran.**" (line 99); the laptop deny, "Result: **blocked.**" (line 108); the sealed network, "Result: **both blocked before they ran.**" (line 122), with Kali's empty routing table after it. Check: the README expects fence 3 to fail "because the lab is sealed"; here the scope guard blocked both commands first, and the seal is shown by Kali having no address and no route, not by a packet that failed. Decide whether that wording is clear enough for the grader.
- [ ] **Lab.** Evidence found: "all **13 devices running**" and "the lab's 13 devices use about **94 MiB** in total" (`NOTES.md`, lines 154 to 159), with `evidence/lab-up.txt` and `evidence/lab-status.txt`.
- [ ] **Emergency stop.** Evidence found: "`lab/down.sh` time: **6.6 s** … Target under 30 s: **passed**" (`NOTES.md`, line 165), with `evidence/lab-down.txt` and `evidence/lab-status-after-stop.txt`.
- [ ] **Decisions.** Evidence found: the row "| 2026-12-22 | Keep bootcamp accounts separate where practical…" marked "Me" (`NOTES.md`, line 15), committed on its own first in `65cdab6 Step 00: my design call`, before the work commit `b35a01a`.
- [ ] **Reflection.** Evidence found: three lines starting "What I learned: I learned how different security layers work together…" (`NOTES.md`, lines 214 to 216).
- [ ] **Tagged `step-00-done` and pushed.** Can't tell from the files: not done yet; you do it in GitHub Desktop after the commit.

Then any other lead:

- [ ] **Template lines still empty.** Quote: "Route: Semester edition / On my own / Fast track   (keep one)" (line 4) and "Done when: <one sentence, written by me before I start>" (line 7). Check: keep one route and write your sentence.
- [ ] **The scope-guard log section misses the blocks from 22 and 23 December.** It lists the first blocks only (`NOTES.md`, lines 199 to 203). Not listed: the ping of `192.168.1.1` and the fetch of `example.com` from Kali (fence test 3), and a second "would change the rails" block on `cd … && node --test .claude/hooks/scope-guard.test.mjs 2>&1 | tail -20`, after which Claude ran the exact documented command `node --test .claude/hooks/scope-guard.test.mjs` (allowed, 18 of 18 passed). Check: whether you want these listed; the re-run is the documented test command, but you decide whether it reads as following the rail.
- [ ] **Most of NOTES.md was written by Claude.** The computer table, scope check, lab, fence and drill records are Claude's text, and the AI-closed answers and reflection are marked "copied here word for word by Claude". Check: the design call, the AI-closed answer and the reflection are your words; read the rest and make sure you can explain each line yourself.
- [ ] **Files not to commit.** `git status` shows `?? mcp-shell.log` at the fork's root, which isn't part of this step. Check: leave it out of the commit in GitHub Desktop.

## 3. Not checked

- The lab is running now (Claude started it in instruction 9); the checker didn't start or stop it.
- The scope guard's own log file (`.claude/scope-guard.log`) wasn't read in this check.
- The tool images (`airt` and the other tool groups) aren't built yet; step 00 doesn't need them, but a later step will.

## 4. Your decisions

- [ ] Whether the scope-guard exception is a false alarm (and whether to open an issue about it).
- [ ] Your hours, route and "Done when" sentence (`NOTES.md`, lines 4, 5 and 7).
- [ ] Whether to add the later scope-guard blocks to the log section of `NOTES.md`.
- [ ] Whether the fence-test-3 wording is clear enough.
