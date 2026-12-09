# Math Solver AI feature review queue

**Paused by the owner on 3 December 2026.** The last verified change kept Tutor on the selected worksheet exercise in the Samsung release. The owner reports positive feedback on the current design. Use the [retrospective](design-retrospective.md) as case evidence for the [playbook design research](../../research/design-program/README.md). Reopen this queue on an explicit app resume.

1 December 2026. Review one user task at a time. The [screen approvals](screen-approval-checklist.md) describe presentation. This queue tracks what each feature must deliver when a learner brings their own input. The dependency column describes the proposed production behavior. A screen that displays a fixture still needs its feature reviewed.

The [feature input and offline AI study](offline-ai-research.md) records the original tool flows, Samsung hardware, package candidates and first model trial for items 8–14.

| Order | Feature | Dependency | Practical review |
|---|---|---|---|
| 1 | Scientific calculator and calculation history | On-device | Enter, edit, evaluate and redisplay expressions. Restore a real calculation with its original angle mode and precision. [Final scope and API](calculator-v1.md) · [Research](calculator-research.md) |
| 2 | Unit converter | On-device | Reference inventory verified on Samsung. Offline package implemented for 9 categories and 50 units. Verified temperature conversion and swap on the Samsung release. [Final scope and API](converter-v1.md) · [Research and device evidence](converter-research.md) |
| 3 | Welcome, subjects, language, appearance and profile preferences | On-device | Verified the original fresh onboarding and offline preference restore. Implemented in the Samsung release. [Behavior and verification](welcome-subjects-profile-v1.md). |
| 4 | Home, study tools directory, shortcuts and search | On-device for the installed catalog | Implemented and verified on Samsung. [Home shortcuts, seven catalog routes, search and return checks](home-study-tools-v1.md#implementation-and-verification--2-december-2026). |
| 5 | Recent activity, history, saved items | On-device for existing local records | Reviewed the original APK on an isolated install. [Final on-device scope, observed deletion behavior and acceptance](recent-history-saved-v1.md). Solved-question browsing, search, bookmarks, Undo and Clear all verified on Samsung. [Release checks](recent-history-saved-v1.md#solved-question-release-verification). Tutor records are deferred with AI integration. |
| 6 | Equation entry and correction | On-device | Type, insert, delete and correct meaningful math. Preserve the draft and distinguish an expression from an equation. |
| 7 | Camera, gallery, photo review and crop | On-device | Capture or select a real worksheet, cancel, retake, correct the crop and recover after permission denial. |
| 8 | Worksheet recognition and equation confirmation | Mixed | Editing the detected equation is local. Compare on-device math recognition against a service using printed and handwritten worksheets before choosing. |
| 9 | Solve, Answer, steps and retry | Mixed | A bounded arithmetic or algebra subset can run locally with deterministic steps. Broader question coverage, pedagogy and unsupported cases need an explicit solver decision. |
| 10 | Study material creation and source import | Mixed | Drafts and format selection are local. Website retrieval needs network access. Generating meaningful content from arbitrary sources needs a generation strategy. |
| 11 | Flashcards | Mixed | Flipping, reviewing and tracking a downloaded deck are local. Creating a new deck from arbitrary notes is a separate capability. |
| 12 | Quiz Me and Mock Test | Mixed | [Quiz Me pilot scope and device review](quiz-me-v1.md). Generate source-based multiple-choice questions once; score, explain, reopen and retry locally. Mock Test retains a separate scope. |
| 13 | Summary and Writing Helper | Generation-dependent for arbitrary text | Draft input and cached results can be local. Define fidelity, corrections and feedback quality with real material. |
| 14 | Tutor and conversation history | Generation-dependent for a fresh reply | Local transcript and retry state; model, context, network or on-device inference decision for new answers. |
| 15 | Pro, credits, purchases, restore and ads | Store/provider-dependent | Review entitlements, real balance, restore and ad inventory separately. Local UI can demonstrate the states. |

For each review, capture the reference doing the task, compare it with the current build, identify the smallest complete production behavior, and record which decision still needs the owner. Calculator v1 is implemented. The Android release was verified on a Samsung handset from Home through editing, evaluation and history restore. Converter v1 is implemented and available for hands-on review on Samsung. The other rows are an inventory.

### Typed questions · 2 December 2026

The editor and answer scope now cover one focused homework question in each of the six selectable subjects. The installed solver baseline covers a subset of mathematical notation. See the [subject examples, missing-context behavior and pilot acceptance checks](../../../../products/ai_math_solver/docs/planning/typed-solver-scope.md).
