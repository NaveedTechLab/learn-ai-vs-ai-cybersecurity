# PCCD-F Paper S, Mock A: answers

Claude wrote these questions; an expert check of the keys is still owed. Report a key you think is wrong as an issue in the bootcamp repo.

1. **D.** Labelled examples with known answers make it supervised. A is wrong: unsupervised has no labels. B is wrong: reinforcement learns from rewards. C is wrong: retrieval fetches documents; it isn't training. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

2. **C.** Clustering without labels finds unusual groups. A is wrong: that needs labels. B is wrong: fine-tuning adapts a model with examples. D is wrong: chaining links prompts. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

3. **D.** Generation is prediction; without grounding it can hallucinate. A is wrong: models don't search live unless given a tool, and that isn't why they invent. B is wrong: training data is incomplete and the model can still invent. C is wrong: it draws on training data, not only the logs. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

4. **D.** Tokens in and out must fit in the window. A is wrong: that is concurrency or rate limiting. B is wrong: that is the training cutoff, not the window. C is wrong: that is a permission, not the window. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

5. **B.** Embeddings put similar meanings near each other. A is wrong: prompts don't index a library of incidents. C is wrong: regex matches exact patterns, not meaning. D is wrong: models don't remember chats between sessions by default. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [Neon: the pgvector extension](https://neon.com/docs/extensions/pgvector).

6. **B.** RAG adds fresh, specific context to each request. A is wrong: that is retraining. C is wrong: that is synthetic data for training. D is wrong: that is ensembling, not retrieval. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [Neon: the pgvector extension](https://neon.com/docs/extensions/pgvector).

7. **A.** Temperature controls randomness in token choice. B is wrong: lower is more predictable. C is wrong: length isn't randomness. D is wrong: window size isn't randomness. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

8. **A.** Agents act through tools, which raises new risks. B is wrong: knowledge doesn't make an agent. C is wrong: that is a classifier. D is wrong: agents still have instructions and a goal. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

9. **A.** Precision is true positives over everything flagged: 900/1000. B is wrong: that is the false share. C is wrong: 100 were wrong. D is wrong: missed attacks affect recall, not precision. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

10. **D.** Drift needs monitoring and retraining. A is wrong: weights don't change by themselves. B is wrong: hardware doesn't cause drift. C is wrong: that is a prompt change, not drift. *PCCD-F Paper S, Domain 1 (SecAI+ 1: Basic AI concepts related to cybersecurity).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

11. **D.** The instruction arrives inside content the model reads, not from the user's own words. A is wrong: direct injection is typed by the user. B is wrong: inversion reconstructs training data. C is wrong: poisoning changes training data. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

12. **B.** Controls outside the model hold whatever the model believes. A is wrong: prompts can be overridden by injected text. C is wrong: bigger models can still be tricked. D is wrong: a self-check shares the same weakness. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

13. **A.** Model output must be treated as untrusted and encoded before display. B is wrong: agency is about tool power. C is wrong: that is about resource use. D is wrong: that is about training data. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

14. **C.** Give tools only the power the task needs. A is wrong: leakage is about exposing the prompt. B is wrong: theft is about the model weights. D is wrong: tool design matters, but the core issue is too much power. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

15. **A.** Guardrails screen traffic around the main model. B is wrong: it isn't a training tool. C is wrong: it isn't a vector store. D is wrong: it doesn't encrypt. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [Llama Guard model card](https://huggingface.co/meta-llama/Llama-Guard-3-8B).

16. **D.** Guardrails reduce risk but can be bypassed; defence in depth and regression tests stay. A is wrong: layers stay: guardrails can be bypassed. B is wrong: new bypasses appear, so tests continue. C is wrong: logs are evidence for defenders. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [NeMo Guardrails](https://docs.nvidia.com/nemo/guardrails/latest/index.html).

17. **B.** Limit what retrieved text can cause. A is wrong: dilution isn't a control. C is wrong: temperature adds randomness, not safety. D is wrong: more rights make an injection worse. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

18. **B.** Querying a model to reveal what it learned leaks data. A is wrong: injection changes behaviour. C is wrong: evasion fools a classifier at use time. D is wrong: jailbreaking bypasses safety rules. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

19. **B.** Evasion changes inputs at use time to fool a model. A is wrong: poisoning targets training. C is wrong: membership inference asks whether a record was in training. D is wrong: supply chain targets components. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

20. **B.** Corrupting training data changes the model's behaviour. A is wrong: injection is at use time. C is wrong: extraction copies a model. D is wrong: side channels leak through timing or power. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

21. **C.** Tool poisoning hides instructions in metadata. A is wrong: descriptions can be malicious. B is wrong: the model needs descriptions to use tools. D is wrong: more access makes it worse. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP MCP Top 10](https://owasp.org/projects/mcp-top-10?tab=top10).

22. **B.** Some formats execute code on load; treat models as supply chain components. A is wrong: the hub doesn't guarantee safety. C is wrong: renaming changes nothing. D is wrong: popularity isn't proof. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

23. **D.** garak is an LLM vulnerability scanner. A is wrong: nmap scans networks. B is wrong: Wireshark captures traffic. C is wrong: hashcat cracks hashes. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [garak, the LLM vulnerability scanner](https://github.com/NVIDIA/garak).

24. **C.** Regression testing for AI behaviour. A is wrong: tests don't train the model. B is wrong: people still review. D is wrong: not every law requires it. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [promptfoo red teaming](https://www.promptfoo.dev/docs/red-team/).

25. **D.** Assume prompts leak. A is wrong: it still leaks. B is wrong: length doesn't hide it. C is wrong: the model must read it in plain text to use it. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

26. **C.** Planted memories steer later sessions. A is wrong: drift is data change. B is wrong: exhaustion is resource use. D is wrong: overfitting is training. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

27. **A.** Provenance and write controls. B is wrong: that is how poisoning gets in. C is wrong: sometimes memory is needed. D is wrong: that mixes data and instructions. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

28. **B.** Unbounded consumption needs limits. A is wrong: prompts don't limit use. C is wrong: temperature doesn't cap usage. D is wrong: more capacity raises the bill. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

29. **A.** Isolation must be enforced below the model. B is wrong: prompts can be overridden. C is wrong: prompts aren't isolation. D is wrong: embedding size doesn't isolate. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [Neon: row-level security](https://neon.com/docs/guides/row-level-security).

30. **B.** Training data can be memorised and repeated. A is wrong: temperature isn't privacy. C is wrong: publishing leaks the data. D is wrong: internal data can still be memorised and leaked. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

31. **C.** Enforce limits where the action happens. A is wrong: prompts can be overridden. B is wrong: size doesn't stop injection. D is wrong: logs see the leak only after it happens. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/2025/12/09/owasp-top-10-for-agentic-applications-the-benchmark-for-agentic-security-in-the-age-of-autonomous-ai/).

32. **A.** It measures both task success and attack success. B is wrong: it isn't a firewall. C is wrong: it isn't storage. D is wrong: it isn't hosting. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [AgentDojo](https://github.com/ethz-spylab/agentdojo).

33. **A.** PyRIT orchestrates automated red-team conversations. B is wrong: an IDS. C is wrong: a network monitor. D is wrong: a template scanner for web apps. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [PyRIT](https://github.com/Azure/PyRIT).

34. **D.** Jailbreaks target the model's behaviour through prompts. A is wrong: hosted models are targeted too. B is wrong: no weights are needed. C is wrong: different layer and technique. *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).* Read: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/).

35. **A.** Correlation reduces noise. B is wrong: logs remain evidence. C is wrong: grouping doesn't prove identity. D is wrong: grouping isn't blocking. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Wazuh documentation](https://documentation.wazuh.com/current/index.html).

36. **B.** Human approval for consequential actions. A is wrong: that skips approval. C is wrong: self-checks aren't approval. D is wrong: after is too late. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Workflows: wait for an event](https://developers.cloudflare.com/workflows/build/events-and-parameters/).

37. **A.** Start with assistive, reversible work. B is wrong: irreversible and risky. C is wrong: rules still matter. D is wrong: changes need review. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

38. **C.** AI claims need sources. A is wrong: acting without evidence risks errors. B is wrong: one miss doesn't mean ignore it all. D is wrong: unverified claims aren't facts. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [MISP documentation](https://www.misp-project.org/documentation/).

39. **B.** Sigma is generic detection as code. A is wrong: not a firewall format. C is wrong: not a malware format. D is wrong: not an ML library. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Sigma rules](https://sigmahq.io/docs/basics/rules.html).

40. **A.** Test detections like code. B is wrong: unchecked. C is wrong: users aren't a test suite. D is wrong: valid syntax isn't correct behaviour. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Sigma rules](https://sigmahq.io/docs/basics/rules.html).

41. **A.** ATT&CK lists tactics and techniques. B is wrong: CVE lists vulnerabilities. C is wrong: CVSS scores severity. D is wrong: OWASP lists web risks. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [MITRE ATT&CK](https://attack.mitre.org/).

42. **C.** Measure honestly, including misses and baseline. A is wrong: hides the misses. B is wrong: not a valid claim. D is wrong: evidence matters. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

43. **C.** Good writing removes the old clue; controls must not depend on it. A is wrong: good writing removes that clue. B is wrong: not workable. D is wrong: replying helps the attacker. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [DMARC.org overview](https://dmarc.org/overview/).

44. **C.** Review AI output. A is wrong: not always. B is wrong: the model can misread logs. D is wrong: timelines need times. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

45. **C.** Cost per investigation is a business metric. A is wrong: cost doesn't set accuracy. B is wrong: they mostly charge by usage. D is wrong: cost isn't safety. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

46. **D.** SOAR automates response. A is wrong: not passwords. B is wrong: not a diagram. C is wrong: not threat intel. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Shuffle SOAR](https://shuffler.io/docs).

47. **C.** Data handling rules apply to AI tools. A is wrong: that is safe and useful. B is wrong: that is how to check it. D is wrong: recording findings is expected. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

48. **B.** AI matches pace; people keep authority. A is wrong: people keep authority. C is wrong: no tool stops all attacks. D is wrong: both sides benefit. *PCCD-F Paper S, Domain 3 (SecAI+ 3: AI-assisted security).* Read: [Anthropic: Disrupting the first reported AI-orchestrated cyber espionage campaign](https://www.anthropic.com/news/disrupting-AI-espionage).

49. **C.** Govern sets the culture and structure; the other three apply to each system. A is wrong: Map is context and risks. B is wrong: Measure is testing. D is wrong: Manage is treating risks. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

50. **C.** 42001 is the AI management system standard. A is wrong: 27001 is information security. B is wrong: CSF is a framework, not certifiable. D is wrong: OWASP is a risk list. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [ISO/IEC 42001: AI management systems](https://www.iso.org/standard/42001).

51. **A.** Governance starts by knowing what AI you run. B is wrong: a model card describes one model. C is wrong: a SIEM collects logs. D is wrong: a pentest tests security. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

52. **D.** Model cards document a model for users. A is wrong: that isn't a model card. B is wrong: never in a model card. C is wrong: hardware isn't the point. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

53. **A.** Credit scoring is listed as high-risk. B is wrong: not banned. C is wrong: not minimal. D is wrong: more is required. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

54. **D.** Accountability sits with named people. A is wrong: models aren't accountable. B is wrong: not alone. C is wrong: vendors don't own your risk. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

55. **B.** Shadow AI needs policy, approved alternatives and technical checks. A is wrong: not workable, and drives shadow use. C is wrong: risk remains. D is wrong: you can't rely on that. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [CompTIA SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

56. **B.** Oversight means real authority to intervene. A is wrong: physical security. C is wrong: not human. D is wrong: feedback isn't oversight. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

57. **D.** Vendor risk includes data use and rights. A is wrong: price isn't risk. B is wrong: a name isn't enough. C is wrong: size isn't assurance. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [ISO/IEC 42001: AI management systems](https://www.iso.org/standard/42001).

58. **C.** Audit needs integrity. A is wrong: not training. B is wrong: not cost. D is wrong: logs record approvals; they don't replace them. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST SP 800-61r3: incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final).

59. **D.** Map controls to all obligations. A is wrong: the rules still apply. B is wrong: not your obligations. C is wrong: one list isn't enough. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [State Bank of Pakistan: Enterprise Technology Governance and Risk Management Framework](https://www.sbp.org.pk/bprd/2017/C5.htm).

60. **D.** Risk metrics need counting. A is wrong: not measurable risk. B is wrong: not risk. C is wrong: popularity isn't risk. *PCCD-F Paper S, Domain 4 (SecAI+ 4: AI governance, risk and compliance).* Read: [NIST AI Risk Management Framework](https://www.nist.gov/itl/ai-risk-management-framework).

## Questions by domain

| Domain | Questions | Minimum for the readiness gate (60%) |
| --- | --- | --- |
| 1. Basic AI concepts related to cybersecurity | 10 | 6 |
| 2. Securing AI systems | 24 | 15 |
| 3. AI-assisted security | 14 | 9 |
| 4. AI governance, risk and compliance | 12 | 8 |
| **Total** | **60** | **48 (80%)** |

The readiness gate (step 36): both mocks of this paper at 80% or better, and no domain below 60% in either. The exam itself passes at 75% with no domain below 60%.
