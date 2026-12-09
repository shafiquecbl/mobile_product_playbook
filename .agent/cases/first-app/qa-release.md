# Math Solver AI · QA and release decision

27 November 2026. **Hold native release.** No store-delivered candidate for the rebuild, live solver or authoritative credit ledger was supplied. The initial ADB inventory listed no connected device this run. The existing browser specimen supports a QA rehearsal and revealed one reproducible interaction defect. Keep the original as the failing baseline and the corrected test fixture as a separate candidate. No store action, customer repair or native change was performed.

## Coverage and run evidence

Target: [worked-example specimen](evidence/2026-11-27/qa/interaction-baseline.html), SHA-256 `b63385734e12a499c0c6b38d793e159b37d44b0bc2674c2f8cc2b8c1b64be8a2`. Chrome 158.0.8127.88 headless, fresh document for each path, CSS viewports 320 × 740 and 390 × 740. The [agreed interaction](ux-flow.md) says cancellation restores the prior draft. The [engineering handoff](engineering-handoff.md) distinguishes local fixtures from the reference build and service.

| Seed and test | Expected | Observed on both widths |
|---|---|---|
| Type `x² − 5x + 6 = 0`, Back to Home, Choose a photo, Cancel, Resume equation | Typed editor, same expression, no photo crop; Solve shows 2 and 3 | Pass. Typed heading, no crop and both roots. |
| Repeat with Take a photo → Deny → Choose a photo → Cancel → Resume equation | Same typed editor and original expression | Fail. “Check the equation” and “Source crop · 2x + 3 = 11” beside the typed quadratic. Solve still returned 2 and 3. |
| Enter `2x + 3 = 11`, simulate unavailable service, submit, disable simulation, Retry | Visible failure, then explained result for the unchanged input | Pass. Result `x = 4` and focus on the result heading. This establishes browser focus and UI state only. |

**Defect QA-01.** First incorrect screen is Resume after the denied-camera → canceled-gallery transition. A learner sees an unrelated equation as the source of their own work. The draft and computed roots survive. Treat this as a blocker for accepting the fallback flow. It is evidence of incorrect fixture context; there is no evidence of another user's data or of a defect in the installed reference app. The direct gallery control distinguishes loss of source context from corruption of the typed draft.

**Local retest.** Apply the [test-only patch](../../research/fixtures/07-cancel-retest.patch) to a copy of the original to generate the corrected candidate, SHA-256 `1d00979ccf2df5230620942d702a7cf5f41cafca68a9768349fed7c88014392b`. On denial → gallery the candidate preserves the initiating draft's source while switching the picker to gallery. The [isolated Repair trial](../../research/07-qa-trials.md) records the normal-control replay. Closure is scoped to that candidate. The original and the native build have separate statuses. [Original resumed screen](evidence/2026-11-27/qa/original-resume.png) · [Corrected fixture resumed screen](evidence/2026-11-27/qa/changed-resume.png)

## Next release gates

| Owner and surface | Required proof | Status |
|---|---|---|
| Mobile lead, signed release candidate | Record target revision, Android package/versionCode, prior supported data and release config. On the intended signed build, verify clean install and upgrade-in-place if this is an update. Compare input origin, prior drafts and pending solve. | Blocked on rebuild artifact and release-route decision. |
| Android QA, physical supported phone | Typed, gallery and camera run on a real worksheet; deny/revoke permission, cancel, correct the sign, show the right first step. Check the ordinary and error routes with TalkBack, enlarged text, real IME, compact viewport and a return after process loss. Select a common and vulnerable supported combination using actual audience inventory. | Native and hardware gates open. Earlier device observations were on the reference app during an outage. |
| Solver owner and QA, controlled service | Confirm the real linear result and both quadratic roots, reject unsupported input with correction, and reconcile one attempt across a lost reply, retry and delayed older result. For the agreed free outcome, verify unchanged balance in the authoritative ledger. | Live outcome, retry side effects, recognition and debit unverified. |
| Release and support owners | Before public exposure, agree cohort, user-outcome and reliability gates, privacy/store readiness, dashboard lag, on-call owner and reassessment time. On a bad candidate stop new exposure where supported, preserve drafts, keep a safe manual edit path, reconcile pending operations and test a compatible fix before resuming. | No production scope or baseline declared. No public release recommended. |

[Phase decision map](../../research/07-qa-release.md) · [Saved owner questions](boss-questions.md)

## Approved first-release prototype

29 November 2026 · Developer-approved visual direction · [Canonical browser prototype](interaction-prototype.html), SHA-256 `cddb91d7495d675c1753a926c387f5839b12f4503c29e0bc81eb1536de2cd8fd`. Chrome 158.0.8127.88 ran local files using fixture permissions, a worksheet, recognition and three worked answers. The archived 27 November baseline retains its original checksum.

| Check | Observed in the approved prototype |
|---|---|
| Type, Camera and Gallery → explained answer | At 320 × 800 and 390 × 800 each route delivered **4** for the plus-sign equation, explained why subtracting 3 preserves equality and showed division by 2 on request. Camera grant, capture, retake and confirmation completed. |
| Recognition, correction and scope | Kept minus → **7**. Corrected plus → **4**. The quadratic showed **2 and 3**, a plotted intercept for each and the next explanation. A cubic and an in-family input without a worked fixture produced separate messages. An unreadable image accepted manual entry. |
| Cancellation, replacement and return | The review copy lost a corrected expression on Adjust crop → Cancel. The approved version snapshots the editing context when opening that adjustment. At both widths Cancel returned to the corrected photo editor, including after opening Retake or Choose another photo. Selecting a replacement instead restarted recognition. Direct gallery cancel and denied camera → gallery cancel restored a typed draft. Denial also allowed completion through typing. |
| Failure and interruption | Offline state kept the input through Edit, Home/Resume and Retry. A late pending callback left the edited screen in place. A new equation opened a clean task. |
| Navigation and accessibility smoke checks | Direct Home and the reviewer’s camera-first comparison both worked. Keypad selection replacement, deletion and keyboard submission worked. Focus moved to the result heading. No horizontal overflow was detected on Home or result at 320 × 640 with 150% root text. The original review URL and gallery links reached the canonical prototype. All eight boards loaded. |

**Decision.** Accept the first-release clickable flow for prototype review. The next design deliverable is the production screen specification. Native Android keyboard, permissions, assistive technology and live solver/OCR behavior remain separate validation gates.
