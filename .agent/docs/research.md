# Research and source register

2026-11-25 · These sources informed the workflow. Record evidence for app-specific claims in the relevant case.

| Decision | Source and application |
|---|---|
| AI entry point | Give contributors a predictable place to start. The root file directs them to the relevant document. [AGENTS.md specification](https://agents.md/) |
| Workflow structure | Organize known steps into a repeatable workflow. For each stage, this workspace specifies the input, action, output, and completion check. [Anthropic Engineering](https://www.anthropic.com/research/building-effective-agents) |
| Lifecycle | Explore and define the problem, then develop and test solutions. Revisit earlier stages when new evidence warrants it. [Design Council](https://www.designcouncil.org.uk/resources/framework-for-innovation) |
| Research and psychology | Turn assumptions into research questions. Observe the task and distinguish what happened from the researcher's interpretation. [Plan research](https://www.gov.uk/service-manual/user-research/plan-user-research-for-your-service) · [Usability testing](https://www.gov.uk/service-manual/user-research/using-moderated-usability-testing) · [Analyse findings](https://www.gov.uk/service-manual/user-research/analyse-a-research-session) |
| UI and accessibility | Assign roles to color and typography. Check hierarchy and legibility using actual app content and settings. [Material color](https://m3.material.io/styles/color/the-color-system) · [Material typography](https://m3.material.io/styles/typography/applying-type) |
| Ads and subscriptions | Evaluate full-screen ads at natural pauses. Verify recurring subscription value and offer terms. [AdMob](https://developers.google.com/admob/android/interstitial) · [Play subscriptions](https://support.google.com/googleplay/android-developer/answer/9900533?hl=en) |
| QA and measurement | Apply core quality checks to the app. Derive signals and metrics from the product goal. [Android core quality](https://developer.android.com/docs/quality-guidelines/core-app-quality) · [Google HEART research](https://research.google/pubs/measuring-the-user-experience-on-a-large-scale-user-centered-metrics-for-web-applications/) |

Phase-specific source assessments, upstream skill decisions, and operator test results are indexed in the [phase development roadmap](roadmap.md).

For illustrated design books and free worked examples, see the [Phase 4 reading guide](../research/04-visual-design-accessibility.md). It pairs each resource with a concrete design exercise.

For phase development, start with the [required research and completion rules](../../AGENTS.md#phase-research-and-completion). Keep coverage evidence and reuse decisions in the phase research record.

## When a new question arises

- Identify the decision the answer could change. Match the source to the question. Use official documentation for platform behavior, task observation for user behavior, and the owner's account for their intent.
- Open the source and record the relevant claim, date or version, applicability, and limitations. If sources disagree, record the material difference and choose the smallest practical test.
- When trying a tool or skill, define the expected output. Use a representative input and compare the result with the stage's completion check. Add the method to the workflow if the benefit is reusable.
- For recurring questions, check the existing record first. Recheck the relevant claim when policy or product versions change, or when the evidence does not support the inference.

Local references include the root AGENTS.md in startup_repo and its active plan, decision, learning log, and handoff patterns under .agent/brain/templates. This workspace keeps the next action in the active plan and product evidence in each case.

For component stress testing, motion, gestures and a mobile browser replay, see the [Emil Kowalski skill comparison](../research/04-emil-design-engineering.md).

For decisions about the free journey, ads, subscriptions and experiment economics, see the [Phase 5 decision map and source register](../research/05-monetization.md).

For implementation handoff, see the [Phase 6 decision map](../research/06-engineering-handoff.md), [state and lifecycle research](../research/06-state-recovery.md) and [API and compatibility research](../research/06-api-contracts.md).

For device selection, release evidence, distribution controls and recovery, see the [Phase 7 decision map and source register](../research/07-qa-release.md).

For outcome selection, telemetry quality, cohort comparison and product decisions, see the [Phase 8 research and source register](../research/08-measurement-learning.md) and [independent trials](../research/08-measurement-trials.md).

The [Mahsa Nasiri redesign study](../research/03-04-mahsa-redesigns.md) compares 14 mobile screens and a motion breakdown, with independent UX and visual transfer tests.

For asset sourcing, commissioning and perceived finish on already usable screens, see the [asset-direction study and matched visual comparison](../research/04-premium-feel-and-assets.md).

For the current Material preset, see the [design system inventory](../research/design-program/design-system-audit.md) and [rendered usage trials](../research/design-program/system-review/review.md). The latter records contrast, touch geometry, keyboard operation and the independent transfer trial.
