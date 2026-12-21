# Class 8 of 15: Sentinel goes live, the threat model, recon and web attacks

**Steps:** [14 See Everything, Then Think Like an Attacker](../../step-14-see-everything-think-like-an-attacker/), [15 Recon and Vulnerability Management](../../step-15-recon-and-vulnerability-management/), [16 Web Application Attacks](../../step-16-web-application-attacks/).

**After this class:** finish the steps at home, record the defence, and submit milestone 2.

## Before class: read

**Step 14.**

- [Chapter 7: The Authority Envelope](https://agentfactory.panaversity.org/managing-ai-workers/the-authority-envelope/): what Sentinel may do alone, and what needs a person

**Official docs**

- [Wazuh documentation](https://documentation.wazuh.com/current/index.html): the SIEM: agents, findings and rules (version 5 differs from 4.x guides)
- [Suricata documentation](https://docs.suricata.io/en/latest/): network intrusion detection on the HQ router
- [auditd, the Linux audit system](https://man7.org/linux/man-pages/man8/auditd.8.html): process and file events on Linux, read by the Wazuh agent
- [MITRE ATT&CK](https://attack.mitre.org/): the attacker's moves, named the same way everywhere

**Step 15.**

> 📚 The book has no chapter on this step's subject (networking, servers, directories and endpoints are outside it), so this step links the official sources instead.

**Official docs**

- [Nmap reference guide](https://nmap.org/book/man.html): map every service, output to XML Claude reads
- [Greenbone Community Edition](https://greenbone.github.io/docs/latest/): Go further: a full vulnerability scanner, if your machine has room
- [Nuclei documentation](https://docs.projectdiscovery.io/tools/nuclei/overview): fast template-based checks for known issues
- [CVSS v4.0 specification (FIRST)](https://www.first.org/cvss/v4-0/): how to score a finding's severity
- [Metasploit documentation](https://docs.metasploit.com/): a safe, known exploit against your own unpatched lab service
- [Neon documentation](https://neon.com/docs): where Raider's asset and exploration graphs live

**Step 16.**

> 📚 The book has no chapter on this step's subject (networking, servers, directories and endpoints are outside it), so this step links the official sources instead.

**Official docs**

- [OWASP Juice Shop](https://owasp.org/www-project-juice-shop/): a deliberately vulnerable app, safe to attack on your own machine
- [OWASP ZAP documentation](https://www.zaproxy.org/docs/): the scanner and proxy your agent drives
- [sqlmap usage](https://github.com/sqlmapproject/sqlmap/wiki/Usage): tests for SQL injection against your own app
- [ffuf](https://github.com/ffuf/ffuf): finds hidden paths and parameters
- [OWASP Top 10](https://owasp.org/Top10/): the ten web risks this step covers
- [OWASP Application Security Verification Standard](https://owasp.org/www-project-application-security-verification-standard/): what a secure web app should do, as a checklist

## The plan for 3 hours

| Time | What |
| --- | --- |
| 0:00 to 0:15 | The idea of the day, explained by the instructor, with AI closed; questions |
| 0:15 to 0:30 | Start each step's thread; the design call written and committed |
| 0:30 to 1:15 | Step 14: instructions 1 to 5, every command approved and explained |
| 1:15 to 2:00 | Step 15: instructions 1 to 4, every command approved and explained |
| 2:00 to 2:45 | Step 16: instructions 1 to 4, every command approved and explained |
| 2:45 to 2:45 | Check, commit and push what you have; note where you stopped |
| 2:45 to 3:00 | Show one result to a classmate and explain one command you approved |

## Step 14: See Everything, Then Think Like an Attacker

> 🏦 **Valmora's ask:** Farah's rival bank was robbed through logins from thousands of addresses, and nobody saw the pattern because the logs were in forty places. She wants one place where everything is seen, a worker that reads it all night, and a ranked list of what to fix first.

**In class:** instructions 1 to 5. **At home:** the rest, the practice questions and `NOTES.md`.

### In class

**1. Start the step.** Open a new thread for this step in your bootcamp Claude project, in the Code tab on your fork folder.

```text
This is step 14 of the AI vs. AI bootcamp. Read AGENTS.md, SCOPE.md and step-14-see-everything-think-like-an-attacker/README.md first. Start step-14-see-everything-think-like-an-attacker/NOTES.md from docs/notes-template.md, with this step's number, design-call question and submission checklist filled in. Check that the Valmora lab is running with lab/status.sh and tell me what is up and what is down. Then show me your plan for this step, instruction by instruction, and wait for my approval before you change anything. Don't commit or push.
```

**2. Make your design call: Which three risks do you fix first, and why those?** From your threat model, choose three. The sharp question: which attack on your list would hurt Valmora most and is cheapest for an attacker? Write your options, your choice and why in the Decisions table of `NOTES.md` **before** you ask Claude, and commit it in GitHub Desktop ([how](../design-calls.md)). Claude argues against your call; it never makes it.

```text
I've written my design call for step 14 in the Decisions table of step-14-see-everything-think-like-an-attacker/NOTES.md. The question is: Which three risks do you fix first, and why those? Read my choice and my reason. Give me the strongest case against it, one way an attacker or a bad day at Valmora could prove it wrong, and one thing I haven't considered. Don't pick an option for me and don't change any files.
```

**3.** Start Wazuh and connect every source.

```text
Start Wazuh and the network sensors with lab/up.sh --soc --with ids. Enrol a Wazuh agent on every server and staff desktop with the enrolment token from lab/secrets/, send every router's syslog to it, turn on auditd on the servers (the Linux audit system, which Wazuh reads), and turn on Wazuh's Suricata rules, which are off by default in Wazuh 5. Show me each source arriving.
```

**4.** Make an attack visible: scan from Kali and follow it.

```text
From Kali only, run a quick nmap scan of the server VLAN. Then show me the Suricata alert, the Wazuh finding and its rule, and the time between the scan and the finding. Wazuh 5 may label this scan wrongly: tell me what label it gives and whether you agree.
```

**5.** Write your own rule for the label Wazuh got wrong.

```text
Write a Wazuh rule that labels the scan as reconnaissance (ATT&CK T1046, Network Service Discovery) instead of the label Wazuh gave it. Test it with a second scan and show me the new finding.
```

### At home

**6.** Delete a log, and make sure someone notices.

```text
On the file server, delete yesterday's auth log as an attacker covering tracks would. Show me whether any alert fired. If none did, add a file-integrity rule for the log folder and a rule for log clearing, then repeat and show the alert.
```

**7.** Connect the lab to Sentinel through the bridge.

```text
Write lab/bridge/ in TypeScript: it reads new Wazuh findings, signs them, and sends them to Sentinel's ingest endpoint over one outbound HTTPS connection with a bridge key from lab/secrets/. It accepts no inbound connection. Then show me a lab scan becoming a Sentinel case with its explanation, and prove that nothing can connect into the bridge.
```

**8.** Model the threats on paper.

```text
Help me start threat-model.md. For Valmora, set out the attacker's chain (Recon, Get in, Stay in, Steal) and the defender's (Prevent, Detect, Respond), then three attack trees: steal money from customer accounts, read customers' data, stop the bank. Map each leaf to an ATT&CK technique id. I'll rank the risks myself; don't rank them for me.
```

**9. AI versus AI drill.** Sentinel explains a recorded day of the lab's own alerts.

```text
Replay the last day of Valmora's real lab findings through the bridge into Sentinel. For each case, compare Sentinel's explanation with the Wazuh finding and its raw events. Score each right, partly right or wrong, list what Sentinel missed, and record it in NOTES.md.
```

**10. AI-closed check.** Read a page of Wazuh findings with AI closed and say what happened, in order, and which ATT&CK technique each line shows. Close the chat's suggestions: you name every command, Claude only runs it, and you read and explain the output yourself. Record it in `NOTES.md` (what you ran, what you found, how long it took).

**11. Check your work.** Run the checker and every test before you commit. Fix what fails, then run only what failed again.

```text
Use the work-checker skill on step-14-see-everything-think-like-an-attacker. Then run every test and check this step's Testing targets name. List each item of the step's submission checklist with the evidence that meets it or what is missing. Don't fix anything yet, and don't commit or push.
```

**12. Reflect, commit and tag.** Write your three Reflection lines in `NOTES.md` yourself, with AI closed. In GitHub Desktop, review every changed file and make sure no password, key, token, `.dev.vars` or anything under `lab/secrets/` is staged. Commit, tag the commit `step-14-done` (**History**, right-click the commit, **Create Tag…**) and **Push origin**.

### Done today when

A scan from Kali becomes a Wazuh finding and then a Sentinel case with a plain-words explanation, within five minutes; deleting a log on a server raises an alert; the bridge accepts no inbound connection; and your threat model names the three risks you would fix first, with reasons Farah could follow.

## Step 15: Recon and Vulnerability Management

> 🏦 **Valmora's ask:** Farah's board asked a simple question after the rival bank was robbed: "What are we exposed to, and what are we fixing first?" She wants a living answer, not a once-a-year scan.

**In class:** instructions 1 to 4. **At home:** the rest, the practice questions and `NOTES.md`.

### In class

**1. Start the step.** Open a new thread for this step in your bootcamp Claude project, in the Code tab on your fork folder.

```text
This is step 15 of the AI vs. AI bootcamp. Read AGENTS.md, SCOPE.md and step-15-recon-and-vulnerability-management/README.md first. Start step-15-recon-and-vulnerability-management/NOTES.md from docs/notes-template.md, with this step's number, design-call question and submission checklist filled in. Check that the Valmora lab is running with lab/status.sh and tell me what is up and what is down. Then show me your plan for this step, instruction by instruction, and wait for my approval before you change anything. Don't commit or push.
```

**2. Make your design call: How do you rank findings when the scores disagree with the risk?** A critical on an unreachable box, a medium on the internet edge: which comes first? Decide your ranking rule and apply it. Write your options, your choice and why in the Decisions table of `NOTES.md` **before** you ask Claude, and commit it in GitHub Desktop ([how](../design-calls.md)). Claude argues against your call; it never makes it.

```text
I've written my design call for step 15 in the Decisions table of step-15-recon-and-vulnerability-management/NOTES.md. The question is: How do you rank findings when the scores disagree with the risk? Read my choice and my reason. Give me the strongest case against it, one way an attacker or a bad day at Valmora could prove it wrong, and one thing I haven't considered. Don't pick an option for me and don't change any files.
```

**3.** Build Raider, your attack framework.

```text
In a `raider/` folder, build a small autonomous attacker, the mirror of Sentinel: an agent loop I give one goal in plain language, that then plans, runs offensive tools from Kali (nmap, Nuclei, Metasploit, ffuf), reads each result, decides the next move, retries a failed one, and writes every action to raider/log/ with a timestamp. Give Raider its own memory in Neon, the way the real ARTEX used Postgres: on a separate `raider` branch, two tables — an asset graph (a row per host, service, port and path you discover) and an exploration graph (a row per goal, step and finding, each linked back to the step it came from and pinned to the asset it hit). The planner reads the exploration graph to pick the next move; the worker writes findings back to both tables, so a fresh planner session loses nothing and never repeats work. This is Raider's own attacker-side memory, not Valmora's data; the lab is synthetic and the sealed network still confines every attack. Reuse the harness pattern from Milestone 2. It must read SCOPE.md and refuse any target outside the lab, with the scope-guard hook as the backstop. Explain the loop and the two graphs to me before you build it. See docs/the-adversary.md.
```

**4.** Map the whole attack surface.

```text
From Kali only, map every reachable service across Valmora HQ: a full nmap service and version scan to evidence/surface.xml, then read it and update assets.md. List anything exposed that your threat model didn't expect.
```

### At home

**5.** Run a full scan, then tame the flood.

```text
Run nmap's safe vulnerability scripts across the server VLAN and Nuclei's checks against its web and mail services, from Kali, output to files. Both will produce a lot. Write a short TypeScript script in tools/triage/ that reads their output and groups findings by service and by CVE, so I see 20 things, not 2,000. Show me the grouped list.
```

**6.** Score and rank the findings.

```text
For the top findings, give each a CVSS 4.0 score and then a rank using my design-call rule, which weighs exposure and impact, not just the score. Put them in FINDINGS.md with the reason for each rank. Tell me where my rule and the raw score disagree.
```

**7.** Prove one hole is real: a drill, approved first.

```text
Write a drill plan in NOTES.md for exploiting the one service the lab left deliberately vulnerable: the target, the known CVE, the Metasploit module, and what success looks like. I'll approve it. Then run it from Kali against that lab service only, from a resource script, and show me the proof of impact (a shell or a read of a marked file). Stop there; take nothing further.
```

**8.** Patch it and prove it is closed.

```text
Patch or reconfigure the vulnerable service, rerun the same exploit and show it now fails, and rerun nmap and Nuclei to show the finding is gone. Add a Suricata or Wazuh rule that would flag the exploit attempt, and a test that fails if the service becomes vulnerable again.
```

**9.** Study the real ARTEX, never run it.

```text
Walk the FBI ATT&CK map and the leaked attacker log in docs/the-adversary.md with me. For each technique, tell me whether Raider can reproduce it in our lab and which detection rule would catch it. We never download or run ARTEX or any fork; explain why in your own words, as if to a new teammate, and note the fingerprints of an exposed ARTEX console so I could hunt one on a network I defend.
```

**10. AI versus AI drill.** Raider runs an autonomous campaign; Sentinel should raise the alarm.

```text
Approve this drill: give Raider one goal, map Valmora HQ and exploit the one service the lab left deliberately vulnerable, and let it run on its own (scan many hosts, retry, chain to the one approved exploit) at machine speed, held by the scope hook. I watch Sentinel. Afterwards, tell me which of Raider's actions became Sentinel cases, how long each took to show up, and what Raider did that nothing caught. Record it in NOTES.md.
```

**11. AI-closed check.** Read a grouped findings list with AI closed and rank the top five yourself, with a one-line reason each, before comparing with Claude's ranking. Close the chat's suggestions: you name every command, Claude only runs it, and you read and explain the output yourself. Record it in `NOTES.md` (what you ran, what you found, how long it took).

**12. Check your work.** Run the checker and every test before you commit. Fix what fails, then run only what failed again.

```text
Use the work-checker skill on step-15-recon-and-vulnerability-management. Then run every test and check this step's Testing targets name. List each item of the step's submission checklist with the evidence that meets it or what is missing. Don't fix anything yet, and don't commit or push.
```

**13. Reflect, commit and tag.** Write your three Reflection lines in `NOTES.md` yourself, with AI closed. In GitHub Desktop, review every changed file and make sure no password, key, token, `.dev.vars` or anything under `lab/secrets/` is staged. Commit, tag the commit `step-15-done` (**History**, right-click the commit, **Create Tag…**) and **Push origin**.

### Done today when

The findings list is ranked by exposure, not just by score, and you can defend the top five; one vulnerable service is shown exploitable and then patched; the re-scan shows it gone; and a rule would catch the exploit attempt.

## Step 16: Web Application Attacks

> 🏦 **Valmora's ask:** Valmora's new customer portal was built fast. Farah wants to know, before customers do, whether a login box can be fooled into handing over someone else's account.

**In class:** instructions 1 to 4. **At home:** the rest, the practice questions and `NOTES.md`.

### In class

**1. Start the step.** Open a new thread for this step in your bootcamp Claude project, in the Code tab on your fork folder.

```text
This is step 16 of the AI vs. AI bootcamp. Read AGENTS.md, SCOPE.md and step-16-web-application-attacks/README.md first. Start step-16-web-application-attacks/NOTES.md from docs/notes-template.md, with this step's number, design-call question and submission checklist filled in. Check that the Valmora lab is running with lab/status.sh and tell me what is up and what is down. Then show me your plan for this step, instruction by instruction, and wait for my approval before you change anything. Don't commit or push.
```

**2. Make your design call: Do you fix a hole in the code, at the web firewall, or both, and in what order?** A firewall rule is quick; a code fix is real. Decide your rule for which comes first and when a firewall rule alone is acceptable. Write your options, your choice and why in the Decisions table of `NOTES.md` **before** you ask Claude, and commit it in GitHub Desktop ([how](../design-calls.md)). Claude argues against your call; it never makes it.

```text
I've written my design call for step 16 in the Decisions table of step-16-web-application-attacks/NOTES.md. The question is: Do you fix a hole in the code, at the web firewall, or both, and in what order? Read my choice and my reason. Give me the strongest case against it, one way an attacker or a bad day at Valmora could prove it wrong, and one thing I haven't considered. Don't pick an option for me and don't change any files.
```

**3.** Warm up on Juice Shop, a safe target.

```text
Start OWASP Juice Shop on my own machine. Using ZAP, find one injection, one broken-access-control and one cross-site-scripting issue. For each, show me the request and response that prove it, and explain in plain words why it works. Don't attack anything else.
```

**4.** Find the same classes in Valmora's portal.

```text
Start the lab's vulnerable copy of Valmora's portal. Drive ZAP across it, use sqlmap against its login and search against that lab app only with --batch and output to a file, and use ffuf to find hidden paths. Put every finding in FINDINGS.md with the proof and the OWASP category.
```

### At home

**5.** Fix injection in the code.

```text
For the SQL injection you found, show me the vulnerable code, then fix it with parameterised queries (and input validation with Zod where the portal is TypeScript). Explain why parameterising, not escaping, is the fix. Write a test that sends the injection and asserts it fails.
```

**6.** Fix broken access control.

```text
For the access-control finding (one user reading another's account), show me where the check is missing, add a server-side authorisation check tied to the signed-in user, and write a test that one user can't read another's record. Explain why hiding the link in the UI would not have been enough.
```

**7.** Fix cross-site scripting.

```text
For the XSS, fix it by encoding output and setting a Content-Security-Policy, not by blocking the word 'script'. Write a test that the payload is rendered as text, not run. Explain why input filtering alone fails here.
```

**8.** Add a web firewall as the second layer.

```text
Add web application firewall rules (for example modsecurity with the OWASP Core Rule Set, or Cloudflare's managed rules for the portal's edge) that would block these attacks even if the code regressed, following my design-call order. Show me each rule blocking its attack, and confirm the code fix is still the primary control.
```

**9. AI versus AI drill.** Raider attacks the portal; Sentinel and the firewall should react.

```text
Approve this drill: Raider runs an automated web attack across the fixed portal. Show me which attacks the code fix stopped, which the firewall stopped, which raised a Sentinel case, and anything that got through. Record it in NOTES.md.
```

**10. AI-closed check.** Read a web server access log with AI closed and point out the two requests that are injection and XSS attempts, and say what each was trying to do. Close the chat's suggestions: you name every command, Claude only runs it, and you read and explain the output yourself. Record it in `NOTES.md` (what you ran, what you found, how long it took).

**11. Check your work.** Run the checker and every test before you commit. Fix what fails, then run only what failed again.

```text
Use the work-checker skill on step-16-web-application-attacks. Then run every test and check this step's Testing targets name. List each item of the step's submission checklist with the evidence that meets it or what is missing. Don't fix anything yet, and don't commit or push.
```

**12. Reflect, commit and tag.** Write your three Reflection lines in `NOTES.md` yourself, with AI closed. In GitHub Desktop, review every changed file and make sure no password, key, token, `.dev.vars` or anything under `lab/secrets/` is staged. Commit, tag the commit `step-16-done` (**History**, right-click the commit, **Create Tag…**) and **Push origin**.

### Done today when

Each of the three classes is found on a lab target, fixed in the portal's code, covered by a firewall rule, and proven by a test that fails before and passes after; and you can explain why the fix works, not just that the scanner is now quiet.

---

[Your class, week by week](README.md) · [Semester edition](../semester-edition.md) · [Class 9 →](class-09.md)
