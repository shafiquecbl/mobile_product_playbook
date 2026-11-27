# Math Solver AI | Product brief

Android 1.0.0 (build 1) · Independent discovery · 27 November 2026

**Working hook.** When a learner gets stuck on a homework question, they can photograph or type the problem and get an explanation of how to solve it. Home leads with “Scan a problem,” and onboarding promises “Every step, explained.” This describes the product's promise. In the reviewed build, we reached question submission by typing an equation and by importing and cropping its image. The backend outage prevented us from evaluating the explanation. [Home](evidence/2026-11-25/return_home.png) · [Image submission](evidence/2026-11-25/photo_submit.png) · [Typed submission outcome](evidence/2026-11-27/comparison/math-end.png)

**Likely audience and occasion.** The clearest use case is a learner who already has a specific question and wants to understand the next step. The scan shortcut and language about getting stuck support that interpretation. The six subjects on Home and the study tools suggest a broader homework companion. The owner's target age, curriculum, and original positioning remain unknown.

| Feature | Role in the learning task | What the walkthrough established |
|---|---|---|
| Solver | Work through the question in front of the learner. | The typed editor and image crop both led to question checking. The Solve action displayed a one-credit cost. |
| Tutor | Ask about a concept or check an answer. | “Explain a concept” opened a prompt. The fractions question persisted in History after the reply failed. |
| Flashcards and Quiz Me | Revisit a topic through revision or practice. | We selected a topic and changed its output format. Generated study content remains unverified. |
| Calculator | Check arithmetic or units during a problem. | It returned 5 for 2 + 3 and converted 150 cm to 1.5 m during the outage. “Show steps” opened the solver flow. |

**What would demonstrate the hook?** For the recorded equation 2x + 3 = 11, check whether the working build returns x = 4, shows a valid sequence of operations, and explains why the same value is subtracted from both sides. Photomath exposed the answer, the sequence, and an expandable first step on this task. That gives us a comparison point for explanation depth. Math Solver AI's strongest distinguishing benefit remains an open question. [Matched walkthrough and feature evidence](case.md)
