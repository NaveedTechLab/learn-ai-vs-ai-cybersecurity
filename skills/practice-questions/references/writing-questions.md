# Writing new questions

Use this when the learner asks for more practice questions or a new mock. You write the whole set and its key **before** the learner sees any of it, save both, and run `validate` until it passes. The verdicts then come from the saved key, never from a judgement made after the learner answers.

## Where to save

- **More questions for a step:** `step-NN-<name>/work/extra/set-N/questions.md` and `answers.md` (the next free N).
- **A new mock:** `step-36-timed-practice-and-booking/work/mock-n-c/` for Paper N or `work/mock-s-c/` for Paper S (then `-d`, and so on), with `questions.md` and `answers.md`. Its sitting answers go in the same folder.

## What to write about

**Never ask the learner what to cover.** The scope is already set:

- **For a step:** only that step's topics: its **What you will learn**, **Key concepts**, **The rails**, and the lessons and docs its README links. Test the ideas the existing questions cover least, and never copy or lightly reword an existing question.
- **For a mock:** the paper's own counts (`docs/pccd-f-exam-guide.md`). Paper N: 100 questions, Domains 1 to 5 at 25, 25, 20, 20 and 10, mirroring CCNA 200-301 v2.0. Paper S: 60 questions, Domains 1 to 4 at 10, 24, 14 and 12, mirroring CompTIA SecAI+ (CY0-001). Mixed order, one right answer each, tagged with paper and domain. Never copy or reconstruct a real exam question.
- **How many:** 10 by default for a step, or what the learner asks for, up to 20 a set.

## The questions file

Open with these lines, then the questions:

```markdown
# Extra practice questions: step NN, set N        (or: # Generated Paper S Mock C)

> 🤖 Claude-written on <date> for extra practice. Its keys haven't been checked by an expert: if one looks wrong, check the lesson it names.
```

Each question:

```markdown
**N.** <a short scenario at a bank, a branch, a SOC or an AI system, then the question>

- A. <option>
- B. <option>
- C. <option>
- D. <option>

*Choose one.*
```

## The answers file

```markdown
N. **B.** <why B is right, in one sentence>. A is wrong: <why>. C is wrong: <why>. D is wrong: <why>. *PCCD-F Paper N, Domain 3 (CCNA 3: IP routing).* Read: [<lesson or doc title>](<a URL copied from a step README>).

For Paper S: *PCCD-F Paper S, Domain 2 (SecAI+ 2: Securing AI systems).*
```

## The style rules (the same as the bootcamp's own questions)

- **Scenarios from many kinds of organisation** (a hospital, a retailer, an insurer, a school), not only Valmora Bank, so the idea transfers.
- **Four options, one right**, and every wrong option a mistake a network engineer or defender could really make: trusting administrative distance before prefix length, a standard ACL near the source, a limit in a prompt instead of in code, a tenant taken from tool input, a detection rule nobody replayed, an AI verdict accepted without evidence. No joke options, and none that argue against themselves.
- **No giveaways.** The right answer is the longest option in no more than about a quarter of the questions, and not the shortest much more often. "Always", "never" or a two-part "X, and Y" shape must not mark the right or wrong options. Spread the right letters across A to D.
- **Plain English,** short sentences, for learners who may read English as a second language.
- **Defensive and high level.** Attack questions ask what an attack is, how it is spotted and how it is stopped, never step-by-step how to carry it out.
- **Never invent a URL.** Every **Read:** link is copied from a step README.
- **Never copy** a question from the four mocks, the steps or any real exam.

## Before the first question

Run `validate` on the folder (`--mock` for a mock). If it says NOT READY, fix every problem in the files and run it again. Then tell the learner: how many questions, that they are Claude-written with keys not checked by an expert, and that a key they doubt is worth checking against its lesson.
