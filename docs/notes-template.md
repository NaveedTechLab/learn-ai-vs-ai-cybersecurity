# Your step notes: the layout

Every step's `NOTES.md` uses this layout, so a grader, a classmate or you, weeks later, can find things fast. You write it yourself, in your own words: Claude may set up the headings, but the answers are yours. Each step's submission checklist says what else its notes must hold; put each under its own heading.

```markdown
# Step NN notes: <the step's title>

Live: https://sentinel-step-NN.<your-subdomain>.workers.dev/mcp   (from step 10; every Worker this step deployed)
Lab: lab/up.sh <flags used> · Docker memory at peak: ___ GB
Route: Semester edition / On my own / Fast track   (keep one)
Hours: in class ___ · at home ___ · total ___
Defence video: <link>   (steps 8, 14, 18, 22, 27, 30 and 33)

Done when: <one sentence, written before you start>

## Decisions

| Date | Decision | Options I considered | Who decided | Why | What would change it |
| --- | --- | --- | --- | --- | --- |
| <date> | <this step's design call> (design call) | <at least two> | Me | <why> | <what evidence would change it> |

## What I did and how to repeat it

<in your words: what you built or changed, the commands Claude ran that matter (you approved each), and how someone repeats it>

## Findings

<from step 13: one line per finding with its status, linking FINDINGS.md>

## Drill

<where there is one: the plan you approved, time to detect, time to contain, what Raider, Sentinel or Claude missed>

## AI-closed check

<where there is one: what you ran, what you found, how long it took; no AI help>

## Scope guard

<any block the scope guard raised in this step, and what you did (from .claude/scope-guard.log)>

## Practice

Practice: 8 of 10 (1 B, 2 D, 3 A, …)
Missed: 4 (Paper N, Domain 2, re-read the VLAN docs), 9 (Paper S, Domain 2, re-read chapter 28)

## Reflection

- What I learned:
- What was hard, and how I got past it:
- What I will learn next on my own:
```

Steps 34 to 36 keep a short `NOTES.md` (route, hours, your verdict and the reflection); their evidence is in `work/`.

**Why the Decisions table first?** Your design call is written and committed before you ask Claude about it. A change of mind is a new dated row, never a rewrite ([design calls](design-calls.md)).

**Why the Practice lines?** The practice questions aren't graded, but the record of what you missed, by PCCD-F paper and domain, is where step 34's revision plan starts. The [practice-questions skill](practice-questions.md) gives you both lines at the end of a step's questions.

**Never put a secret, a password, a token or anything from a real system in your notes.**

---

[Back to the README](../README.md)
