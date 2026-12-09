# Quiz Me · practice quiz pilot

2 December 2026. Scope proposal for the internal Android pilot. The learner should be able to supply study material, answer a question independently, understand a mistake and practice it again after closing the app.

## What we observed

| Surface | Observation | Implication |
|---|---|---|
| Original Math Solver AI on Samsung | Home → Quiz Me opened Enter a topic, Scan notes or photos and Import from a website. The topic setup also offered paste, gallery and camera, then Quiz / Flashcards / Summary, Middle school / High school / College, example topics and a one-credit Start quiz action. Choosing Quadratic equations populated the setup. The walkthrough ended before the credit action. [Original setup](evidence/2026-12-02/quiz-reference-setup.png) | Source and school level are real controls. The source of the questions, live answer quality, scoring, credit deduction and persistence are unverified. No question-count control appeared on this setup. |
| Our installed pilot on Samsung | Home → Quiz Me opened “Sample · Question 1 of 5”, with 3x = 12 and three choices. Tapping Check answer without selecting an option returned “Your answer: x = 4” and “Correct”. The controller initializes the first choice to the key. The service returns five fixed equations; restart clears the choice. Quiz Me and Mock Test share this controller. [Pilot sample](evidence/2026-12-02/quiz-pilot-sample.png) | Keep the question surface and deliberate Check answer interaction. Both entry routes should open real source setup. Start every fresh item unanswered. Protect the separate Mock Test flow when changing shared state. |

## What the evidence supports

- NotebookLM offers optional quiz customization, explanations, end-of-quiz results and retakes. Quizlet Practice Tests offer question count, type and a time limit for exam simulation. These are product precedents. Our proposed Quiz Me is untimed practice; exam timing belongs with Mock Test. [Google help](https://support.google.com/gemininotebook/answer/16958963?hl=en) · [Quizlet help](https://help.quizlet.com/hc/en-au/articles/25946589648013-Studying-with-Practice-Tests)
- In controlled multiple-choice learning experiments, feedback improved later correct recall and reduced recall of incorrect alternatives. The effect of timing varied by condition. Showing a brief explanation immediately after an explicit check is our choice for a practice session. We have no outcome data from this app’s learners yet. [Butler, Karpicke & Roediger](https://learninglab.psych.purdue.edu/downloads/2007/2007_Butler_Karpicke_Roediger_JEPA.pdf)
- NBME’s professional guidance emphasizes a focused question with one best answer. Use that general principle across subjects. Require plausible alternatives that answer the same question, comparable units and an unambiguous key. Verify mathematical equivalence independently for supported expressions. The medical subject matter in the guide is specific to its audience. [NBME](https://www.nbme.org/news/engaging-faculty-item-writing-workshops/)

## Proposed learner flow

1. **Create.** Home shortcut and Tools directory enter the same setup with Quiz selected. Reuse the text/notes input, camera, gallery, full-size photo review and fixed Generate action. A bare URL offers paste-text recovery. A topic invites established knowledge. Supplied notes or a photo constrain questions to their evidence. Preserve signs, units, exceptions and negation. Mixed topic and notes use the topic as focus within those notes. New questions must make sense after the photo is closed.
2. **Customize.** Put number of questions after Format. Default to Auto and offer Custom. For the first feasibility run, test 1, 5 and 10 questions. Ten is a proposed pilot ceiling conditional on quality and latency, not a known learner preference or a limit inherited from Flashcards. Fewer defensible items are acceptable; show the actual total. Offer optional learner level, defaulting to the source or topic; labels are Middle school, High school and College. Level adjusts vocabulary and reasoning depth within the source. Evaluate whether level is useful before introducing a separate difficulty selector. Reuse the current text and photo intake limits for the pilot.
3. **Answer.** Show title, question n of N and three plausible choices. Nothing starts selected. Let the learner change a choice until Check answer. On check, commit once, mark their answer and the correct answer using text and an icon, and explain the result. For a wrong choice, show the specific correction. Keep feedback visible until Next. Preserve established tap, transition, large-text, RTL and reduced-motion behavior.
4. **Review.** Show first-attempt score and item-by-item results. Offer Retry missed when mistakes exist, plus Retake all. Retry uses the same saved questions locally and has a separate score. Preserve the original score. On retry, clear choices and withhold the key until Check. Reuse is practice on previously seen items; a fresh transfer question requires a new generation.
5. **Return.** Save the validated quiz once in local History, then checkpoint committed answers and position. Restore the same unanswered or checked screen after restart; a checked answer awaiting Next must reopen with its explanation. Saved questions, scoring and retries work offline. On a local write failure keep the current quiz usable, identify the unsaved state and offer retry without generating again.

### Matched walkthrough

For “practice solving 4x + 3 = 19”, the existing shortcut delivers an unrelated preselected sample. The proposed path is Text → enter the equation → Generate quiz → choose → Check answer. It adds an input step and enables relevant questions. Open a saved quiz from History when the objective is immediate repeat practice. On both paths the learner can see what Check will submit; only an independently chosen answer can establish a first-attempt score. These are operator observations and design predictions.

**Example item.** “For 4x + 3 = 19, what is x?” Options: 4, 16 and 5.5. If the learner chooses 16, show “Subtracting 3 gives 4x = 16. Divide by 4 to get x = 4.” If they choose 5.5, explain that subtracting 3 undoes the addition. Describe the arithmetic without claiming to know what the learner was thinking.

## Package handoff

Proposed contract: add a separate `generateQuiz(QuizRequest) → GeneratedQuiz` operation in `study_ai`. Reuse source handling, language, optional photo, App Check and typed transport failures. QuizRequest adds optional target count and learner level. The generation package owns prompting, response decoding and validation. Flutter owns presentation; the app's activity layer owns durable quiz and attempt snapshots.

| Data | Required invariants |
|---|---|
| GeneratedQuiz | Stable local quiz ID, title, ordered questions, actual count. Each question has a stable ID, stem, three options with stable IDs, one correct option ID, worked explanation and a short correction for each wrong choice. Source-based items need supporting text or an explicit derivation from the supplied facts. Keep the raw source/photo out of activity storage. |
| Answer quality | Reject missing/duplicate options, repeated stems, invalid keys, empty explanations, mismatched units and ambiguous or equivalent choices wherever detectable. Grade by option ID. Treat model assertions and exact quote matches as insufficient proof of correctness. Inspect sampled results against independent expected answers. Reject unusable items; if none survive, retain the source and offer retry or edit. |
| Attempt | Quiz ID, attempt ID, included question IDs, stable option ordering, checked answers, current position and state. Score locally from committed answers. Double tap, interrupted save, reopen or retry must not count a response twice. |

**Pilot acceptance.** Try a bare topic, one-fact note with an oversized target, a paragraph with negation, a legible worksheet photo, an unreadable photo, and English and Arabic math notation. Exercise correct and wrong choices, last-item feedback, retry missed, perfect score, offline restart, denied camera permission, provider timeout and disk failure. For each fixture record requested/accepted count, agreement with the independently checked key and explanation, time to the first usable question and any duplicate or unsupported claim. A wrong key, two correct options, unintended answer reveal, duplicate score or lost saved attempt blocks that path. Recheck both Quiz Me entry points and the existing Mock Test.

**Later decisions.** Open-ended grading requires a rubric and grading-quality evidence. Timed exams belong in Mock Test. Website retrieval needs a verified importer. Longer quizzes need a count/latency/quality trial. The next engineering check is one vertical slice: one supplied note → validated item → one wrong choice → explanation → offline History reopen and retry.

## Approved Mock Test follow-up

The AI response for a generated Mock Test must include one positive integer duration for the entire test. Use an explicit unit in the contract, such as estimatedDurationSeconds. The app uses that duration for one local countdown across questions. Quiz Me stays untimed. Implement and test the countdown in the separate Mock Test feature.

## Implemented pilot and verification · 2 December 2026

Both Quiz Me shortcuts now open the shared study source form. Text and photo generation call the quiz operation once. Each accepted question has three ordered options, a zero-based answer key, a worked explanation and individual corrections for the two distractors. Immutable positions act as question and option IDs within a persisted quiz. Attempts checkpoint the checked answer before the learner advances. A retry retains the original responses and first score.

On a Samsung SM-G998B running the internal Firebase debug build, the note “Tray A contains exactly 7 blue blocks” produced one question in about nine seconds including automated screen polling. Its options were 5, 7 and 9 blue blocks. Choosing 5 gave the expected correction and score. Force-stopping the app and opening the saved quiz from History restored the checked question with its feedback. Retrying the missed item with 7 produced 1/1 while retaining the original 0/1. A widget test independently verified that generation was called once across the attempts.

The pilot checks structural validity and simple numeric equivalents. Semantic correctness across subjects, languages and the upper count limit still needs sampling before broader release.

The Samsung system picker also returned the synthetic worksheet math-study-review.png. Photo → Generate quiz produced “Class Observation Book Data” with three questions. Its first item asked about the number of blue books on Shelf P. This run verifies photo intake and generation; only the separate text fixture was graded end to end on the handset.

## Approved visual restoration and Mock Test

The production binding had inserted a 12 logical-pixel spacer between title and progress and substituted a text-only card. Restored the approved header rhythm and the shared question card. The graph-paper area has a minimum height of 145 logical pixels and expands for long text. Generated math can supply a separate equation for the centered serif treatment. Prose and previously saved questions use the whole stem. The disabled action prompts the learner to choose an answer; checking, feedback and next actions remain explicit. Solution and study-material History rows share the original title and caption typography.

Mock Test now generates from the same source inputs with one AI-estimated duration. Learners see the time before starting. Timed attempts persist their deadline, selected answers and position, including when the process exits. Manual submission and expiry lead to a local score and individual answer review. Retakes create separate attempts from the saved questions.

On the Samsung internal debug build, a generated one-question Mock Test proposed 0:30 for the whole test. Choosing Seven and submitting scored 1/1, and the approved review screen reopened from History. A fresh retake kept the prior score. With the second attempt unanswered and the app force-stopped past its deadline, reopening showed “Time is up”, 0/1, and an unanswered item whose review explained the correct option. The same build reopened a previously generated Quiz Me question with the restored graph-paper card; selecting an option changed the footer from “Choose an answer” to “Check answer”.

[Quiz before selection](evidence/2026-12-02/quiz-restored-question.png) · [Quiz after selection](evidence/2026-12-02/quiz-restored-selected.png) · [History](evidence/2026-12-02/study-activity-type.png) · [Mock Test setup](evidence/2026-12-02/mock-ready.png) · [Running timer](evidence/2026-12-02/mock-in-progress.png) · [Mock Test review](evidence/2026-12-02/mock-review.png)

A live algebra generation separated “Solve the given equation for x.” from the centered “3x = 12”. Selecting “x = 4” enabled Check answer. [Math card on Samsung](evidence/2026-12-02/quiz-restored-math-selected.png)
