# The loop: find, attack, fix, prove, detect

Every security step in this bootcamp (13 to 33) follows one loop, and a step isn't done until every weakness it finds has gone all the way round. It is what makes ethical hacking defensive: the attack is only the middle of the job.

1. **Find** the weakness: a scan, a review, a threat model or a drill shows it.
2. **Attack** it in your own lab, and only there, to show it is real. Record what you ran (the command, approved by you) and what happened.
3. **Fix** it: a config, a code change, a rule, a process. The smallest fix that closes the hole, with a business reason.
4. **Prove** the fix with a **test** that fails before the fix and passes after. It runs again in every later step, so the hole stays closed.
5. **Detect** the attempt with a **rule** (Sigma, Suricata, a Wazuh rule or a Sentinel check) and show it firing when you replay the attack.

## FINDINGS.md

Each step's `FINDINGS.md` has one entry per weakness, in this shape:

```markdown
## F-13-01: Default password on the file server's admin account

- Severity: High (CVSS 4.0 vector and score, from step 15 on)
- Found: how, and when (link to evidence/)
- Attack: what you ran in the lab, approved by you, and what it showed (evidence/f-13-01-attack.txt)
- Fix: what changed, and why this fix (lab/configs/..., commit)
- Test: tests/default-passwords.sh, failed before the fix, passes after (evidence/f-13-01-test.txt)
- Detection: detections/default-user-login.yml, fired on replay (evidence/f-13-01-alert.json)
- Sentinel: what Sentinel said about it (from step 14)
- Status: Closed / Accepted risk (who accepted it, and why) / Open (why, and by when)
```

A finding may stay **Open** only with a reason and a date, and **Accepted risk** only with a named person at Valmora who accepted it (Farah, or the IT lead) and why. Everything else is **Closed**.

## Why every attack needs a test and a rule

- **A fix without a test** comes undone. A later change, a restored backup or a new server brings the hole back, and nobody notices.
- **A fix without a detection rule** leaves you blind to the attempt. Attackers try the same thing on the next server; the rule is how you see them doing it.
- **An attack without a fix** is just damage. In this bootcamp it also breaks a rail ([ETHICS.md](../ETHICS.md), rule 7).

From step 18 on, your findings also feed `REPORT.md`, written as a professional test report.

---

[Back to the README](../README.md) · [Safety and scope](safety-and-scope.md)
