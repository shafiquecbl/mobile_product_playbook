# Math Solver AI · case brief

Start with the [discovery closeout](discovery-closeout.md). Read the [one-page product brief](product-brief.md) for the current synthesis, the [proposed first-release scope](first-release-scope.md) for the rebuild milestone, and the [learner journey map](learner-journey.md) for the observed input routes. The [interaction handoff](ux-flow.md) explains the selected rebuild flow and links to its clickable prototype.

The goal is to understand and improve the Android app independently, then compare our product decisions with the owner's method. The independent device walkthrough began on 2026-11-25.

| Source | What we know so far | Next check |
|---|---|---|
| User's account | The owner studied two apps. One provided design inspiration. The other reportedly reached 100 million users. | Confirm the reference apps, what the reach figure measures, and the sequence of decisions. |
| User's account | The app is installed on the user's device. The owner is expected to supply an APK. Some features are reportedly disabled through the backend. | Record the app version and available access when the walkthrough begins. The admin panel and API are optional inputs. |

The initial product hypothesis and observed access conditions are recorded below. For the first independent finding, follow the [discovery guide](../../docs/discovery.md) and use the evidence, decisions, and stage results sections from the [case template](../../docs/case-template.md). See the [saved questions](boss-questions.md) for the owner discussion.

## Independent walkthrough · 2026-11-25

**Setup.** Installed Math Solver AI for Android, version 1.0.0 (build 1), Samsung SM-G998B running Android 15, English selected. This was an expert walkthrough of the existing install. The launch was cold and showed onboarding. App data was retained. The operator selected Math and granted camera access for this session.

**Task.** Starting on Home, obtain and understand the steps for solving an algebra equation. A successful outcome would show a correct answer and enough reasoning to follow it. The typed example has roots 2 and 3. The image example has solution 4. These expected values were calculated independently.

| Area | Action and observed outcome | Evidence |
|---|---|---|
| First use | The splash promised “Every step, explained”. A full-screen test ad appeared before language selection. Onboarding introduced input methods, explanations, tutoring, and study tools. Selecting Math enabled continuation. Native test ads and an AdMob validator overlay were visible. Production placements and frequency remain unknown. | [Launch test ad](evidence/2026-11-25/ad.png) |
| Home and input | Home emphasized scanning and offered six subjects. Selecting Math opened the camera permission prompt. After denial the prompt reappeared. Granting one-time access exposed camera preview, Gallery, and Type. | [Home](evidence/2026-11-25/return_home.png) |
| Typed solve | In Type, selecting the built-in quadratic populated the editor. Solve displayed a one-credit cost. Submitting reached “Reading your question”, then “You're offline” and “No credit used”. Retry produced the same error. Open history returned to Home. A later background/foreground cycle resumed Home. | [Equation ready](evidence/2026-11-25/solve_ready.png) · [Retry result](evidence/2026-11-25/retry_result.png) |
| Image solve | Imported a generated image of 2x + 3 = 11 through Gallery. Dragged a crop corner and selected Use this. The app showed the selected equation in the checking screen and then the same offline state. Recognition accuracy and solution quality remain unverified. The temporary test image was removed from the phone. | [Adjusted crop](evidence/2026-11-25/crop_verified.png) · [Image submitted](evidence/2026-11-25/photo_submit.png) |
| Tutor | Explain a concept prefilled a prompt. Sending a question about fractions led to a connection error with a Retry action. The response content remains unverified. | [Tutor error](evidence/2026-11-25/tutor_result.png) |
| Tools and Pro | Tools showed practice options including Mock Test and Quiz Me. Quiz Me offered a typed topic, scanned notes/photos, or website import. Get more showed zero credits and defined one credit as one solve or tool. Opening Pro showed a price-loading error. The starting credit balance, live offer, and subscription price are unknown. | [Credits](evidence/2026-11-25/credits.png) · [Pro pricing state](evidence/2026-11-25/pro.png) |

**Interpretation.** The strongest candidate hook is turning a snapped or typed question into an explanation a learner can follow. Onboarding and Home support this interpretation. Tutor and the study tools suggest a broader homework-assistant proposition. Neither actual student preference nor the owner's original intent has been established.

**Open checks.** Android reported a validated Wi-Fi network during the run. This does not establish reachability of the app's own services. The reason for the errors is unknown. Repeat the two recorded problems on a known-working configuration, verify the steps and answers, then check follow-up questions and history after a successful solve. Live worksheet capture and tool-generated results remain unverified.

## Offline discovery · 2026-11-27

The user confirmed that the backend is offline and that no additional owner resources have arrived. The November 25 observations stand as recorded. The outage blocks checking live answers. Tutor responses, tool generation, and pricing need independent retests when their services are available.

**Decision to investigate.** Can a student who already knows the equation start typing it from Home without help? In the observed Math route, the camera permission prompt appeared before Type was visible. This raises a discoverability question. One walkthrough cannot establish how often students struggle or whether another route works better.

**Independent comparison.** We selected Photomath as a category example. The owner's two reference apps remain unidentified. Google's help describes a calculator for manual entry, editing a scanned expression, and selecting a solving method to reveal its steps. This is documentation evidence. The competitor's first-launch experience and permission behavior still need direct observation. [Photomath keyboard](https://support.google.com/photomath/answer/14335006?hl=en) · [Scan and edit](https://support.google.com/photomath/answer/14333327?hl=en-GB)

**Independent walkthrough task.** Starting at Home, enter 2x + 3 = 11 without taking a photo and stop before submitting. The repeat visit below records the route taken by the reviewer. How a first-time learner would find it remains unknown.

## Repeat visit with the backend unavailable · 2026-11-27

**Scope.** Expert walkthrough on the same Samsung SM-G998B, build 1.0.0 (1), using the existing install and its data. Wi-Fi stayed on. These results establish behavior during the reported service outage. Full airplane-mode support would require a separate test. A cold launch showed a test interstitial, then opened Home without repeating onboarding.

| Task | Observed result | Evidence |
|---|---|---|
| Enter an equation from Home | Home → Math → camera screen → Type. This session showed no permission dialog. Entered 2x + 3 = 11 directly in the editor and reached an enabled one-credit Solve button. The Home study shortcuts found by scrolling were Quiz Me, Flashcards, Writing helper, and Calculator. | [Ready to solve](evidence/2026-11-27/manual-ready.png) |
| Use the math keypad | With the Samsung keyboard open, tapping Σ opened a second keypad, pushed the equation field out of view, and displayed a bottom-overflow warning. Reproduced twice. Android Back hid the system keyboard and made the equation and math keypad visible together. This finding is specific to the tested device and build. | [First occurrence](evidence/2026-11-27/symbols.png) · [Repeat](evidence/2026-11-27/symbols-second.png) · [After Back](evidence/2026-11-27/symbols-back.png) |
| Calculate and convert | Home → Calculator → Scientific returned 5 for 2 + 3. Its history showed the expression and result. Show steps led to the offline state, and Back restored the calculation. Converter returned 1.5 m for 150 cm. | [Calculation](evidence/2026-11-27/calc-result.png) · [Calculator history](evidence/2026-11-27/calc-history.png) · [Steps unavailable](evidence/2026-11-27/calc-steps-end.png) · [Conversion](evidence/2026-11-27/converter-result.png) |
| Reopen earlier work | Profile → History listed the November 25 fractions prompt despite its failed response. Reopening restored the question and an error with Retry. Saved showed an empty state and explained bookmarking. This history contained a Tutor conversation. Calculator history was accessed from the calculator. | [History list](evidence/2026-11-27/profile-history.png) · [Reopened chat](evidence/2026-11-27/history-open.png) · [Saved filter](evidence/2026-11-27/history-saved.png) |
| Prepare a study activity | Searching Tools for “flash” returned Flashcards. Opened Enter a topic, chose Quadratic equations, and switched from Flashcards to Summary. The topic persisted, length choices appeared, and the enabled action displayed a one-credit cost. Stopped before generation. | [Search result](evidence/2026-11-27/tool-search.png) · [Prepared summary](evidence/2026-11-27/flash-ready.png) |
| Change preferences | Switched English to Arabic and observed mirrored Profile navigation. Restored English. Switched System to Dark, verified the Profile appearance, then restored System. Finished on Home. | [Arabic Profile](evidence/2026-11-27/language-ar.png) · [Dark Profile](evidence/2026-11-27/theme-dark.png) · [Final Home](evidence/2026-11-27/end-home.png) |

**Discovery synthesis.** The primary promise is help when a learner gets stuck on a question. Onboarding promises an explanation, and the most prominent Home action opens the scanner. Both photo and typed input lead to question checking. Tutor, Flashcards, and Quiz Me offer related study activities. An alternative interpretation is a general study assistant, but the Home hierarchy gives the question-solving task more prominence. Successful delivery of the explanation still requires a working solver.

**Monetization observation.** The user reported that an ad occupied roughly half of the screen and made content hard to see. The captured Tools view also shows a large test ad alongside the tools. Record placement and timing for later monetization analysis. Screen coverage was not measured. [Tools screen](evidence/2026-11-27/tool-search.png)

**Scope.** This case uses independent walkthroughs and source research. The reviewer can establish what the interface presents and what happened on the device. Learner preferences and prevalence of difficulties remain unknown. Live worksheet capture, successful explanations, generated study content, paid entitlements, and live offers remain unverified.

## Matched task comparison · 2026-11-27

**Question.** Starting with a known equation, how does each app take a learner from manual entry to understanding the first algebraic step? Both tests used the same Samsung SM-G998B and the equation 2x + 3 = 11. A correct result is x = 4 because substituting 4 gives 11. We selected Photomath as a category reference independently of the owner's references.

| Stage | Math Solver AI 1.0.0 (build 1) | Photomath 8.48.0 (build 70001016) |
|---|---|---|
| Entry conditions | Existing install, returning session. From Home, selecting Math opened the scanner. Type opened an editable question. | Newly installed from Google Play (Google LLC). Skipped onboarding and declined camera and notification permissions. The scanner explained the restriction and the Calculator control remained available. [Entry screen](evidence/2026-11-27/comparison/entry.png) |
| Enter and submit | Typed the exact equation and tapped Solve, labeled one credit. [Editor](evidence/2026-11-27/comparison/math-type.png) | Entered the same expression with the built-in math keys and tapped Show Solution. [Calculator](evidence/2026-11-27/comparison/input.png) |
| Answer | Reached the offline state with “No credit used” during the reported backend outage. No answer was displayed. [Submission outcome](evidence/2026-11-27/comparison/math-end.png) | Scrolled through Solutions to the equation-solving card. It displayed x = 4. |
| Explanation | The successful explanation flow remains unverified. | Show Solving Steps revealed the progression from moving the constant, to calculating 11 − 3, to dividing both sides by 2. Expanding the first row highlighted the change from +3 to −3. [Steps](evidence/2026-11-27/comparison/steps-final.png) · [Expanded first step](evidence/2026-11-27/comparison/expanded.png) |

**What this establishes.** Both apps support typed input from a scan-oriented interface. Photomath exposes the answer, then a sequence of operations, then detail for an individual operation. This gives the team three concrete things to look for when our solver returns. Launch conditions differed, so this run establishes the available routes and outcomes only. It does not rank onboarding speed or learning effectiveness. The matched task was typed without taking a photo. Photomath's camera recognition and edit-after-scan behavior remain documentation-only in this comparison. [Official calculator guide](https://support.google.com/photomath/answer/14335006?hl=en) · [Official scanning guide](https://support.google.com/photomath/answer/14333327?hl=en)

**Live camera follow-up · 2026-11-27.** Tested the physical shutter, Retake, crop adjustment, and Use this with a blank frame. The app reached the same offline checking state as Gallery. Recognition of a photographed equation remains unverified. [Updated journey](learner-journey.md)

**Phase 4 · 27 November 2026.** The [visual handoff](visual-handoff.md) records the crop-first worksheet review, light and dark roles, and tested correction and return behavior. [Open the specimen](visual-specimen.html) or [view the mobile render](visual-review.png). Native Android accessibility remains open.

**Visual direction comparison.** The [matched screen renders](visual-directions.png) cover review and solution. Precision instrument aligns the two signs for the typeset fixture. The [decision and measurements](visual-handoff.md#workbook-and-precision-instrument-comparison) describe the real-photo retest.

**Phase 3 and 4 redo.** Independent operators repeated the image-to-explanation and sign-review tasks using each revised skill in isolation. The direct entry saved one activation on the tested gallery path. The instrument direction aligned the displayed and editable expressions. See the [observations, alternative cue and limits](../../research/03-04-isolated-trials.md#rendered-math-solver-pilot). The same research record links cross-category desk and browser trials.

**Phase 5 · 27 November 2026.** The [monetization decision](monetization.md) keeps the first explained solve uninterrupted in the prototype. It links the credit, offline, pricing and ad evidence and assigns the live checks needed to reconsider ads, packs or Pro.

**Phase 6 · 27 November 2026.** The [engineering handoff](engineering-handoff.md) traces the typed path through the worked-example specimen, records four browser checks, defines the proposed solver boundary and keeps native persistence and live-service verification open.

**Phase 7 · 27 November 2026.** The [QA and release record](qa-release.md) holds native release and records QA-01 on a simulated permission and gallery path, its control, and a separate corrected-specimen retest.

**Phase 8 · 28 November 2026.** The [measurement decision](measurement-learning.md) compares complete cancellation tasks across two browser fixtures. An observed submit-time edit resolves an apparent worksheet discrepancy. The learner outcome and live baseline remain open.
