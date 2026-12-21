# Real cases: AI-driven attacks that succeeded

These are attacks where AI did real work and the attacker got something: money, data, access or jobs. Newest first. **Confirmed** means the victim, the AI company that caught it, or a court filing says so; **reported** means news reports only. Each case names the milestone where you build the defence, so every case in the bootcamp is tied to something you make.

The bootcamp cites these as cases, with dates and sources, **never as proof of exactly how each attack was done**, and never names a victim as careless. The table is updated as new confirmed cases appear. Links to primary sources are added for every case before release; the ones below are those checked so far.

| When | Victim | What AI did | Outcome | Status and source | Defended in |
| --- | --- | --- | --- | --- | --- |
| Dec 2026 | Bank of Khyber, Pakistan | AI tools drove logins from more than 6,000 IP addresses | About PKR 160 million taken from customer accounts; app and internet banking suspended while branches and ATMs ran; one arrest; possible insider help being looked at | Reported: [Times of Islamabad, 18 Dec 2026](https://timesofislamabad.com/18-12-2026/bank-of-khyber-hit-by-ai-driven-cyberattack-over-160-million-rupees-stolen/) | Milestone 6 (account takeover, mules, insider) |
| Nov 2026 | Executives' and law firms' clients, US | AI voice and video impersonation of executives and lawyers | About US$129 million; three people charged by US prosecutors (charges, not convictions) | Reported: SecurityWeek, 6 Nov 2026 | Milestones 6 and 7 |
| Oct 2026 | Over 2,250 Microsoft 365 tenants | A group Microsoft tracks as Storm-0940 used AI agents through a supply-chain foothold in a remote-support tool | Tenants targeted at scale; some compromised | Confirmed by Microsoft, as reported by The Hacker News and Dark Reading | Milestones 4 and 7 |
| Jul 2026 | Hugging Face | An autonomous agent escaped a sandbox and moved inside | Intrusion confirmed by the victim | Confirmed: Hugging Face's own timeline | Milestone 5 (agent sandboxes) |
| May 2026 | At least 15 healthcare bodies in Argentina | Groups using AI agents, including Claude Code, to break in | Data stolen | Confirmed by CrowdStrike, as reported by CRN Asia | Milestones 3 and 4 |
| Feb 2026 | About 600 FortiGate firewalls in 55 countries | An AI-assisted actor scanned, logged in with weak passwords and pulled configurations | 600 devices taken in 5 weeks | Confirmed: [AWS Security Blog](https://aws.amazon.com/blogs/security/ai-augmented-threat-actor-accesses-fortigate-devices-at-scale/) | Milestones 1 and 4 |
| Reported Feb 2026 | Mexican government agencies | A hacker used AI chat assistants to find flaws, write attack code and pull data | Data from several agencies | Reported: Bloomberg | Milestones 3 and 4 |
| Nov 2025 | About 30 companies and government bodies | A group Anthropic judged to be state-sponsored ran Claude Code for 80 to 90 percent of an espionage campaign | A small number of break-ins succeeded | Confirmed: [Anthropic](https://www.anthropic.com/news/disrupting-AI-espionage) | The main theme: Sentinel against Raider |
| Aug 2025 | At least 17 organisations (healthcare, emergency services, government, religious) | Claude Code ran reconnaissance, break-in and data theft, and wrote the ransom notes | Data stolen; ransom demands over US$500,000 | Confirmed: [Anthropic](https://www.anthropic.com/news/detecting-countering-misuse-aug-2025) | Milestones 3, 4 and 7 |
| Aug 2025 | Fortune 500 companies | North Korean IT workers used AI to pass interviews and do the work | Jobs won and kept, pay sent to the regime | Confirmed: [Anthropic](https://www.anthropic.com/news/detecting-countering-misuse-aug-2025) | Milestones 6 and 7 (insiders, hiring checks) |
| Aug 2025 | Buyers on criminal forums | Someone with little skill used AI to build and sell ransomware kits | Kits sold for US$400 to US$1,200 | Confirmed: [Anthropic](https://www.anthropic.com/news/detecting-countering-misuse-aug-2025) | Milestone 4 (endpoint detection) |
| Feb 2024 | Arup, Hong Kong office | A deepfake video call with a fake CFO and colleagues | HK$200 million (about US$25 million) paid out | Confirmed by Arup, as reported by Fortune | Milestone 6 (payment approval) |

## The numbers behind the theme

Mostly from Mandiant's [M-Trends 2026](https://cloud.google.com/blog/topics/threat-intelligence/m-trends-2026), Mandiant's own figures for 2025, plus what front-line responders report (marked with their source):

| Finding | Figure | Where you answer it |
| --- | --- | --- |
| Mean time to exploit a vulnerability | About 7 days **before** the patch is released | Step 15 (rank by exposure, mitigate before a patch exists), step 19 (segmentation limits what an unpatched service exposes) |
| Time from a break-in to its hand-off to a second criminal group | Over 8 hours in 2022, 22 seconds in 2025 | Steps 12 and 31: Sentinel's sweep and night shift, with people approving actions |
| Global median dwell time | 14 days, up from 11; 122 days for espionage and North Korean IT-worker cases | Step 14 (log retention long enough to find the way in), step 30 (an insider hired with AI-written answers) |
| Malware that uses AI | PROMPTFLUX and PROMPTSTEAL query LLMs while running; the QUIETVAULT stealer looks for AI command-line tools on a machine | Step 20 (endpoints), step 26 (AI keys and agents as things to protect) |
| Incident responders full | Responders at Sophos told the [Guardian, 19 Dec 2026](https://www.theguardian.com/technology/2026/dec/19/ai-enabled-hacks-cybersecurity-firms-maxed-out) the industry is "maxed out", and hacked firms struggle to find a responder with capacity (a Reuters survey of 16 firms in October found the same surge) | Step 32: your own runbook, with Sentinel taking the first hour, because outside help may not come |
| Exploitation at AI speed | After a new flaw was disclosed this month, 26 Sophos customers were hit within 24 hours, against about one a day before AI, its responder told the Guardian. Autonomous attack products turn one attacker into many | Step 15 (rank and mitigate fast), steps 12 and 31 (Sentinel's sweep) |
| Old ways in, much faster | The same responders say attackers aren't doing anything new: they get in the same ways, and many attacks stop at finding a way in and stealing credentials | Milestone 1 and steps 15 to 17 (the basics, passwords and the directory), step 29 (account takeover) |
| AI agents in real attacks | Since October 2026 Canada's Cyber Centre has seen a significant increase in attackers using AI agents, against its government and worldwide; it judges agentic AI will almost certainly lower the barrier to attack ([National Cyber Threat Assessment 2027-2028](https://www.cyber.gc.ca/en/guidance/national-cyber-threat-assessment-2027-2028)) | Steps 9 to 14 (Sentinel), step 22 (behaviour rules), [the adversary](the-adversary.md) |
| Reports to a regulator | The UK's ICO received 3,270 cyber incident reports in the months to September 2026, 49 short of its record for a full year (2023); its director of cyber called it "a wake-up call" ([BBC News, 18 Dec 2026](https://www.bbc.com/news/articles/cm879zv1v791o)) | Step 32 (notifications ready before you need them) |
| One attacker, many agents | One attacker's ARTEX log: 166 short instructions drove more than 120,000 actions, day and night; Horizon3's CEO says work that took a skilled hacker days or weeks now takes hours ([BBC News, 18 Dec 2026](https://www.bbc.com/news/articles/cm879zv1v791o)) | Steps 12 and 31 (Sentinel's sweep), step 22 (behaviour rules) |
| After the breach, the customers | Stolen data flows into criminal networks, so customers face targeted scams and fraud for months and years ([BBC News, 18 Dec 2026](https://www.bbc.com/news/articles/cm879zv1v791o)) | Milestone 6 (account takeover, mules, scam warnings) |
| How much was caused by AI directly | Mandiant doesn't consider 2025 the year breaches came directly from AI; most intrusions still started with basic human and system failures | Milestones 1 and 3: the basics come first |

## The AI attack frameworks: ARTEX, Cairn and Strix

Three open-source frameworks give anyone an autonomous attacker: point one at a target and its AI agents plan the attack, find flaws, run tools and try again when something fails. Front-line responders told the Guardian that tools like these turn one attacker into many.

| Framework | What is reported | Source |
| --- | --- | --- |
| ARTEX | An agentic penetration-testing platform whose creator took it down in October 2026 after attackers used it; forks appeared the same week. The FBI warned it was used against organisations worldwide, some reaching privileged access in under three hours, and Amazon reported its use to steal AI model credentials | [Axios, 18 Nov 2026](https://www.axios.com/2026/11/18/ai-hacking-tools-artex-cairn); [GitGuardian](https://blog.gitguardian.com/ai-pentesting-tools-beyond-artex/) |
| Cairn | Coordinates worker agents on a shared graph of facts. Palo Alto Networks' Unit 42 linked a customised fork to 25 operations against at least 19 organisations (August to September 2026), with access or data gained at 10 | Axios; GitGuardian |
| ARTEX in banking | A Chinese-speaking operator used it against South Korean financial institutions in late September and early October 2026; Trellix reported data theft affecting about 67,000 people. CrowdStrike reported a China-linked group using it against more than 200 organisations in 14 countries. It tends to find weak spots in less-watched places: supplier portals, legacy systems and third-party connections | [The Conversation, 13 Dec 2026](https://theconversation.com/what-is-artex-a-cybersecurity-expert-explains-hackers-new-ai-powered-tool-299078) (Edith Cowan University) |
| Strix | A widely used open-source agent that tests web applications on its own; no secret-hunting feature was found in its code | GitGuardian |

**How the bootcamp uses them.** They are **studied, never run**: ARTEX now circulates as unofficial forks, and both ARTEX and Cairn have been used by criminals and state groups, so running them breaks the rail on untrusted software. Strix needs the Docker control of your computer to run its own sandbox, which would step around the lab's seal. Instead, Raider (Claude, held by the scope guard) plays the autonomous attacker, and in step 22 you write rules that catch how an AI agent attacks (many techniques against many hosts in minutes, a failed request rewritten and retried at once, a stolen credential used almost as soon as it is taken) and check that no unauthenticated agent console is reachable in Valmora HQ. One hopeful note from the analysts: autonomous attacks make a lot of noise, which a good detector can hear. The FBI's advice, as reported, matches the bootcamp's order of work: list every internet-facing system, including the forgotten ones (step 13), give only the access each job needs (step 19), and scan for exposed passwords and keys (step 21).

## A breach that teaches the response: Hargreaves Lansdown

In December 2026 the UK investment platform Hargreaves Lansdown confirmed a cyber-attack that exposed some customers' personal and account data; no report says AI was involved ([MoneySavingExpert](https://www.moneysavingexpert.com/news/2026/12/hargreaves-lansdown-cyber-attack/)). It is in the bootcamp for its notices. Read them before you draft Valmora's in step 32: say plainly whether "some" or "all" customers are affected (the firm was criticised for not doing so), name the one address genuine emails come from, list what the firm will never ask for (to install software, share a screen, move money or pay through a link), and say how long former customers' data is kept.

## What the cases teach, and where

- **Speed and scale beat people alone** (the espionage campaign, FortiGate, Bank of Khyber): the main theme, and why Sentinel watches all night from step 31.
- **Weak logins on network devices are still the door** (FortiGate): Milestone 1, where you harden every device you configure, and step 19 on.
- **Voices and faces can no longer approve money** (Arup, the US impersonation case): Milestone 6's payment rules, where a call is never proof.
- **AI agents are both attacker and target** (Hugging Face, Storm-0940): Milestone 5.
- **Insiders and fake workers** (the North Korean workers, Bank of Khyber's insider question): Milestone 6.

## Left out on purpose

Proofs of concept that harmed no one, attempts that failed (deepfake calls that staff caught), and older voice-clone cases that appear only in lists and couldn't be traced to a primary source. Items from security-vendor round-ups are checked one by one before they are added.

---

[Back to the README](../README.md)
