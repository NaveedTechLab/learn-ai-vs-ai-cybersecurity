# PCCD-F Paper S, Mock B: answers

Claude wrote these questions; an expert check of the keys is still owed. Report a key you think is wrong as an issue in the bootcamp repo.

1. **A.** Models count text in tokens. B is wrong: that is an auth token, a different meaning. C is wrong: sentences are many tokens. D is wrong: tokens are usually longer than one letter. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

2. **B.** Recall is frauds found over all frauds: 50/100. A is wrong: it missed half. C is wrong: false alarms affect precision. D is wrong: the numbers give 50%. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

3. **A.** Fine-tuning changes the weights. B is wrong: that is prompting; weights don't change. C is wrong: that is RAG; weights don't change. D is wrong: that is quantisation or distillation. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

4. **C.** Models don't separate instructions from data reliably. A is wrong: it isn't encrypted in use. B is wrong: the model must read it to use it. D is wrong: the OS doesn't enforce prompts. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

5. **D.** Code rules give the same answer every time. A is wrong: prompts can be ignored. B is wrong: scores vary and can be manipulated. C is wrong: a second model shares the same weakness. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

6. **C.** Modes are data types. A is wrong: that is distribution. B is wrong: languages are still one data type. D is wrong: sharing isn't modality. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

7. **A.** Generative models create convincing voices. B is wrong: detection finds odd events; it doesn't fake voices. C is wrong: transcription turns speech into text. D is wrong: classification labels; it doesn't create. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

8. **A.** False negatives are misses. B is wrong: that is a false positive. C is wrong: that is a true positive. D is wrong: that is a true negative. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

9. **B.** Local brings control and responsibility. A is wrong: they can be attacked locally. C is wrong: not always. D is wrong: large models need strong hardware. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [Ollama](https://docs.ollama.com/).

10. **C.** Grounded answers cite evidence. A is wrong: temperature isn't grounding. B is wrong: length isn't grounding. D is wrong: fine-tuning doesn't cite sources. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [Neon: the pgvector extension](https://neon.com/docs/extensions/pgvector).

11. **B.** The user's own message tries to change the model's instructions. A is wrong: indirect comes from content the model reads. C is wrong: poisoning changes training data. D is wrong: theft copies the model. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

12. **D.** Limit the blast radius in the data layer. A is wrong: prompts can be bypassed. B is wrong: that leaks more and controls nothing. C is wrong: a reviewer model can be tricked too. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [Neon: row-level security](https://neon.com/docs/guides/row-level-security).

13. **B.** Many queries can approximate a model. A is wrong: inversion recovers training data, not behaviour. C is wrong: injection changes behaviour, not copies it. D is wrong: evasion fools a classifier. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

14. **C.** Limit and watch queries. A is wrong: more output helps the attacker. B is wrong: logs are needed to spot extraction. D is wrong: prompts don't limit queries. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

15. **B.** It probes training membership, a privacy risk. A is wrong: that is prompt leakage. C is wrong: that is infrastructure recon. D is wrong: that is credential theft. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

16. **D.** Know and verify components. A is wrong: unchecked updates bring risk. B is wrong: mirrors can be tampered with. C is wrong: open-source parts need scanning too. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

17. **D.** Tools approved once can change later. A is wrong: that targets a site users visit. B is wrong: that resends captured messages. C is wrong: that tricks clicks. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP MCP Top 10](https://owasp.org/projects/mcp-top-10?tab=top10).

18. **A.** Watch for definition changes. B is wrong: that is the weakness. C is wrong: that enables a rug pull. D is wrong: reviewers need them. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP MCP Top 10](https://owasp.org/projects/mcp-top-10?tab=top10).

19. **B.** Least privilege. A is wrong: far too much power. C is wrong: secrets in prompts leak. D is wrong: logging doesn't limit the damage. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [Neon: row-level security](https://neon.com/docs/guides/row-level-security).

20. **C.** Never execute model output without checks. A is wrong: users steer the model through prompts. B is wrong: harm, not just speed. D is wrong: cost isn't the main risk. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

21. **A.** Filters are one layer. B is wrong: no filter stops every jailbreak. C is wrong: injection is reduced, not removed. D is wrong: text output needs them too. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [LLM Guard](https://protectai.github.io/llm-guard/).

22. **C.** Regressions block release. A is wrong: a known hole ships. B is wrong: hides the risk. D is wrong: hides the risk. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [promptfoo red teaming](https://www.promptfoo.dev/docs/red-team/).

23. **C.** Web content is untrusted. A is wrong: length is a quality issue, not the main risk. B is wrong: public facts aren't the main risk. D is wrong: format isn't the risk. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

24. **D.** Contain what browsing can cause. A is wrong: actions need limits. B is wrong: secrets leak. C is wrong: running downloads is dangerous. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

25. **D.** Enforce data rules in code. A is wrong: prompts can fail. B is wrong: guides don't enforce. C is wrong: training doesn't guarantee output. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

26. **B.** Autonomy needs bounds for consequential actions. A is wrong: that is bounded, maybe too much. C is wrong: that is limited. D is wrong: logging is good practice. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

27. **B.** Inter-agent messages are another injection path. A is wrong: they can. C is wrong: encryption doesn't stop injected content. D is wrong: accuracy isn't the security risk. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

28. **D.** Isolation applies to vectors too. A is wrong: they can. B is wrong: that is the leak. C is wrong: they aren't encryption. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [Neon: the pgvector extension](https://neon.com/docs/extensions/pgvector).

29. **A.** Isolation limits damage. B is wrong: no isolation. C is wrong: too much power. D is wrong: secrets exposed. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

30. **B.** A gateway centralises controls. A is wrong: not training. C is wrong: not storage. D is wrong: not authoring. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

31. **C.** Fix, test, record. A is wrong: risk remains. B is wrong: disclose responsibly, after fixing. D is wrong: too drastic as a first step. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [promptfoo red teaming](https://www.promptfoo.dev/docs/red-team/).

32. **B.** Limit the value of a leak. A is wrong: cost isn't the reason. C is wrong: not true. D is wrong: speed isn't the reason. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

33. **C.** Rendering links or images can leak data. A is wrong: not resource exhaustion. B is wrong: not password guessing. D is wrong: CSRF forges requests; this leaks data out. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

34. **B.** Control what output can fetch. A is wrong: formatting isn't control. C is wrong: that is the risk. D is wrong: logs alone don't prevent the leak. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

35. **C.** Tune and retest. A is wrong: loses the detection. B is wrong: breaks operations. D is wrong: fatigue grows and real alerts are missed. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Sigma rules](https://sigmahq.io/docs/basics/rules.html).

36. **B.** Assist prioritisation. A is wrong: scans are still needed. C is wrong: patches need testing and approval. D is wrong: CVSS stays useful. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CVSS v4.0 specification (FIRST)](https://www.first.org/cvss/v4-0/).

37. **A.** A fair baseline tests the claim. B is wrong: fair, not flattering. C is wrong: not always. D is wrong: not required for every tool. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Sigma rules](https://sigmahq.io/docs/basics/rules.html).

38. **A.** Enrich from sources, not guesses. B is wrong: that is hallucination. C is wrong: that isn't enrichment. D is wrong: that isn't enrichment. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [MISP documentation](https://www.misp-project.org/documentation/).

39. **A.** Evidence first. B is wrong: not enough to check. C is wrong: approval comes first. D is wrong: privacy matters. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Velociraptor documentation](https://docs.velociraptor.app/).

40. **A.** Same bar for all code. B is wrong: not true. C is wrong: it needs tests. D is wrong: it can contain secrets. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [gitleaks](https://github.com/gitleaks/gitleaks).

41. **C.** Unsafe = disproportionate or harmful action. A is wrong: that is safe. B is wrong: that is safe. D is wrong: that is good practice. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

42. **D.** Assist with safe checks. A is wrong: never engage the attacker. B is wrong: unsafe. C is wrong: loses evidence. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [GoPhish user guide](https://docs.getgophish.com/user-guide).

43. **A.** Repeatable testing. B is wrong: not the aim. C is wrong: no test proves that. D is wrong: live monitoring stays. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Atomic Red Team](https://github.com/redcanaryco/atomic-red-team).

44. **C.** Clear and honest. A is wrong: too long to be useful. B is wrong: uncertainty matters. D is wrong: guesses aren't facts. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

45. **D.** Suricata watches the network. A is wrong: not a model. B is wrong: not a cracker. C is wrong: not storage. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Suricata documentation](https://docs.suricata.io/en/latest/).

46. **D.** Periodic correlation finds slow patterns. A is wrong: not always. B is wrong: it complements the SIEM. C is wrong: sweeps don't train the model. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Cloudflare cron triggers](https://developers.cloudflare.com/workers/configuration/cron-triggers/).

47. **D.** Bound consequential actions. A is wrong: no limit. B is wrong: models shouldn't set their own limits. C is wrong: far too broad. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Workflows: wait for an event](https://developers.cloudflare.com/workflows/build/events-and-parameters/).

48. **D.** Accuracy of times and sources. A is wrong: style isn't accuracy. B is wrong: length isn't accuracy. C is wrong: reviews are blameless. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

49. **A.** Measure assesses and tracks. B is wrong: Govern is structure. C is wrong: Map is context. D is wrong: Manage is response. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

50. **B.** Documentation makes responsibility clear. A is wrong: not the aim. C is wrong: not the aim. D is wrong: not directly. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

51. **A.** Assess impacts before deployment. B is wrong: that is performance. C is wrong: that is security only. D is wrong: not risk. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [ISO/IEC 42001: AI management systems](https://www.iso.org/standard/42001).

52. **B.** Collect and use only what is needed. A is wrong: not a principle. C is wrong: not a principle here. D is wrong: not a principle. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

53. **C.** Test for fairness. A is wrong: it can. B is wrong: any model can. D is wrong: size doesn't fix it. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

54. **D.** Explainability needs records. A is wrong: not evidence. B is wrong: not enough. C is wrong: not evidence. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

55. **C.** Appetite guides decisions. A is wrong: performance. B is wrong: capacity. D is wrong: popularity. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

56. **D.** Lifecycle includes decommissioning. A is wrong: systems end. B is wrong: you own the decision. C is wrong: news alone isn't a reason. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [ISO/IEC 42001: AI management systems](https://www.iso.org/standard/42001).

57. **C.** Complementary standards. A is wrong: it doesn't replace. B is wrong: different scope. D is wrong: reversed. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [ISO/IEC 27001](https://www.iso.org/standard/27001).

58. **A.** Training use is a key contract term. B is wrong: not always. C is wrong: models can memorise. D is wrong: not required. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

59. **B.** AI incidents need their own playbooks, linked to the main plan. A is wrong: not training. C is wrong: not marketing. D is wrong: it links to the main plan. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

60. **D.** Risk changes after launch. A is wrong: not enough. B is wrong: not this. C is wrong: not this. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

## Questions by domain

| Domain | Questions | Minimum for the readiness gate (60%) |
| --- | --- | --- |
| 1. Basic AI concepts related to cybersecurity | 10 | 6 |
| 2. Securing AI systems | 24 | 15 |
| 3. AI-assisted security | 14 | 9 |
| 4. AI governance, risk and compliance | 12 | 8 |
| **Total** | **60** | **48 (80%)** |

The readiness gate (step 36): both mocks of this paper at 80% or better, and no domain below 60% in either. The exam itself passes at 75% with no domain below 60%.
