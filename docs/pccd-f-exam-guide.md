# PCCD-F exam guide

**PCCD-F, Panaversity Certified Cyber Defender: Foundations**, is Panaversity's own exam for this bootcamp, and the first one you sit. It has two papers. Each mirrors an outside exam domain for domain, so passing a paper is your signal that you are ready to book the exam it mirrors:

- **Paper N (Network)** mirrors Cisco's [CCNA 200-301 v2.0](https://learningcontent.cisco.com/documents/marketing/exam-topics/200-301_CCNA_v2.0_Exam_Topics_PDF.pdf).
- **Paper S (Secure AI)** mirrors CompTIA's [SecAI+ (CY0-001)](https://www.comptia.org/en-us/certifications/secai/).

Panaversity writes every PCCD-F question. None is copied from, or rebuilt out of, a Cisco or CompTIA exam, and you must never share a real exam's questions, before or after you sit it. Cisco and CompTIA don't endorse this bootcamp or PCCD-F.

> [!NOTE]
> This guide is a **draft for the first cohort**. The fee, the proctoring provider and the exact booking steps will be added here before the first sitting. The blueprint, the pass rules and the readiness gate below are what steps 34 to 36 prepare you for.

## The two papers

| | Paper N | Paper S |
| --- | --- | --- |
| Mirrors | Cisco CCNA 200-301 v2.0 | CompTIA SecAI+ (CY0-001) |
| Questions | 100 | 60 |
| Time | 120 minutes | 60 minutes |
| Question type | Scenario questions, four options, one right answer | Scenario questions, four options, one right answer |
| Pass | 75 percent (75 of 100), and no domain below 60 percent | 75 percent (45 of 60), and no domain below 60 percent |
| Scored | out of 500 | out of 500 |

You may sit the papers on the same day or apart, in either order. Your PCCD-F score is the sum of the two papers, out of 1,000, and a passed score is added to your total in the [Official All Pakistan AI Talent Ranking](https://github.com/panaversity/learn-mcp/blob/main/RANKING.md). You hold PCCD-F once you have passed both papers.

**AI closed.** Both papers are sat with no AI, no notes, no internet and no lab. The bootcamp's graded fork, drills and defences are the practical proof; PCCD-F checks that the knowledge is yours.

## Paper N blueprint

| Domain | Mirrors CCNA v2.0 domain | Questions | Minimum to pass (60%) | Main steps |
| --- | --- | --- | --- | --- |
| N1 | 1. Network infrastructure and connectivity | 25 | 15 | 1, 2, 8, 13 |
| N2 | 2. Switching and network access | 25 | 15 | 3, 4, 8, 13 |
| N3 | 3. IP routing | 20 | 12 | 5, 8 |
| N4 | 4. Network services and security | 20 | 12 | 1, 6, 8, 13, 14, 17, 19 |
| N5 | 5. AI, and network operations and management | 10 | 6 | 7 to 10 |

## Paper S blueprint

| Domain | Mirrors SecAI+ domain | Questions | Minimum to pass (60%) | Main steps |
| --- | --- | --- | --- | --- |
| S1 | 1. Basic AI concepts related to cybersecurity | 10 | 6 | 14, 23, 25 |
| S2 | 2. Securing AI systems | 24 | 15 | 10, 11, 21, 23 to 27, 31 |
| S3 | 3. AI-assisted security | 14 | 9 | 10, 12, 14 to 16, 18, 20 to 22, 27, 29, 31, 32 |
| S4 | 4. AI governance, risk and compliance | 12 | 8 | 00, 7, 26, 30, 32 |

The question counts follow the outside exams' published weights: CCNA v2.0's five domains and SecAI+'s 17, 40, 24 and 19 percent. The step 33 capstone touches every domain. The [certification map](certification-map.md) shows every step's domains, and step 34 asks you to map each domain to the files in your own fork that show it. Step 28's bank-fraud work maps to neither outside exam; it is bootcamp only.

## How the bootcamp prepares you

1. **Practice questions in every build step.** Ten scenario questions at the end of steps 1 to 33, each tagged with its paper and domain (`*PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).*`). Not graded. The [practice-questions skill](practice-questions.md) asks them one at a time, and your `NOTES.md` keeps a line of what you missed.
2. **Step 34: know the exams.** You build `tools/scorer/`, which scores any sitting by paper and domain, and `work/exam-map.md`, which maps each domain to your evidence.
3. **Step 35: revise your weak domains.** A plan by domain, AI-closed drills on your own lab, and a pace drill.
4. **Step 36: timed mocks and booking.** Two fixed mocks of each paper, sat once each under exam conditions, then the readiness gate and your booking.

## The four mocks

| Mock | Folder | Questions | Time |
| --- | --- | --- | --- |
| Paper N, Mock A | `step-36-timed-practice-and-booking/mock-n-a/` | 100 | 120 minutes |
| Paper N, Mock B | `step-36-timed-practice-and-booking/mock-n-b/` | 100 | 120 minutes |
| Paper S, Mock A | `step-36-timed-practice-and-booking/mock-s-a/` | 60 | 60 minutes |
| Paper S, Mock B | `step-36-timed-practice-and-booking/mock-s-b/` | 60 | 60 minutes |

Each follows its paper's domain counts exactly, shares no question with another mock or with the practice questions, and ends `answers.md` with a domain table. Sit each once, timed, before you have seen any of its questions: with the practice-questions skill (which shows nothing before the sitting starts and gives no verdict until it ends) or on paper. The mocks are Claude-written and their keys still need an expert check; if a key looks wrong after your sitting, raise an issue in the bootcamp repo.

## The readiness gate

Book a paper only when **both of its mocks score 80 percent or better, with no domain below 60 percent in either.** That is 80 of 100 for Paper N and 48 of 60 for Paper S. The gate is higher than the pass mark on purpose: a mock you have prepared for is easier than an exam you haven't seen.

If you miss the gate on a paper, go back to step 35 for its weak domains and sit a new Claude-written mock of that paper (it never counts toward the gate), then the next fixed mock when you are ready. Your design call in step 36 decides whether you sit the ready paper first or wait for both.

## Rules for the first cohort (draft)

- **Online and proctored**, booked through Panaversity. Provider and fee: to be announced here.
- **Retakes:** after 14 days, at most three sittings of a paper in any 12 months.
- **Valid** for three years.
- **No prerequisite** to sit, but the bootcamp's steps 34 to 36 are how you get ready.

## Then: CCNA and SecAI+

A pass on Paper N is your signal to book CCNA; a pass on Paper S, to book SecAI+. Both are paid exams, booked on their owners' sites. Please read these plainly:

- **The bootcamp prepares you to pass; it can't guarantee it.** Before launch, every official objective is mapped to a step, the map is reviewed independently, and a pilot cohort's mock results are checked.
- **CCNA v2.0 testing starts on 3 February 2027**, and the bootcamp teaches v2.0. CCNA from zero often takes 150 hours or more on its own; if you are new to networking, plan extra revision in step 35.
- **CompTIA recommends 3 to 4 years in IT before SecAI+.** The labs stand in for some of that experience, not all of it.
- Check each exam's current topics, price and rules on its owner's site before you book: [Cisco CCNA](https://www.cisco.com/site/us/en/learn/training-certifications/certifications/enterprise/ccna/index.html), [CompTIA SecAI+](https://www.comptia.org/en-us/certifications/secai/).

---

[Back to the README](../README.md) · [Certification map](certification-map.md) · [Step 34](../step-34-know-the-exams/README.md)
