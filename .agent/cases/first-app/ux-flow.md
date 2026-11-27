# Math Solver AI | Home to the first explained step

27 November 2026 · Phase 3 interaction handoff for the first working release. Open the [clickable worked-example prototype](interaction-prototype.html) in a browser. The reviewer controls switch Home layout, simulate offline service and simulate an unreadable photo. No account, camera or solver connection is needed.

**Decision.** Start the rebuild with three named choices on Home: **Type an equation**, **Take a photo**, **Choose a photo**. Ask for camera permission only on capture. For photo input, keep the source visible while editing the recognized expression. Show the submitted equation, every answer and the first explained operation together. Later steps can expand. These are proposed interactions within the [agreed scope](first-release-scope.md).

## What the device showed

Home displayed a prominent scanning action. On the recorded typed path, Math opened a scanner where Type appeared at the bottom. A first permission denial led to another prompt. The gallery and blank-camera runs reached crop and question checking. A retry could return to the same offline message. The visible “No credit used” statement was never independently reconciled with a balance. The healthy result with expandable reasoning was observed in Photomath. The ad-size concern was the team's report. Captures show test inventory and placement. Commerce belongs to the later milestone. [Home](evidence/2026-11-27/end-home.png) · [Scanner](evidence/2026-11-25/scan_entry.png) · [Matched task and recovery](learner-journey.md) · [Case notes](case.md)

## The two Home sketches

| Same task: get the answer to 2x + 3 = 11 and inspect why the first change works | A · Direct choices | B · Scanner-first hub |
|---|---|---|
| Fresh Home | Type an equation · Take a photo · Choose a photo | Scan a problem → Take a photo · Choose a photo · Type an equation |
| Known short equation | Type → editor | Scan → Type → editor. “Scan” gives little indication that a keyboard follows. |
| Worksheet on paper | Take a photo → permission or preview | Scan → Take a photo → same permission or preview. The single prominent entry may suit a camera-oriented visit. |
| Saved image | Choose a photo → picker | Scan → Choose a photo → picker. Both use the same downstream states. |
| Return with a draft | Resume equation → populated editor | Same resume action to avoid making a returning person reconstruct work. |

B is a viable proposed comparator modeled on the reference entry. It moves permission behind capture so either design can support typed and gallery input after denial. In the matched fixture A removes one route-selection action on fresh Home. That is an interface property. Whether learners notice a route sooner, understand more, or prefer the extra emphasis on scanning is unknown. Reopen if comparable unaided tasks favor scanner prominence for worksheet users while preserving successful typed and gallery completion.

## Chosen states and control behavior

| From | Action and feedback | Recovery or return |
|---|---|---|
| Home | Type opens a labeled equation field. Camera opens permission only when needed. Gallery opens the picker. | Return with an existing draft via Resume equation. Prototype memory lasts for the open page. |
| Picker / camera | Select or capture one worksheet. Review the framing. | Cancel restores the previous Home or hub and existing draft. Denial leaves Type and Gallery usable. Retake returns to capture. |
| Crop | Adjust the frame, or accept the full image using **Review equation**. Keeping that name tells the reviewer the next action is inspection. | Return from review without losing the manually corrected sign. A fresh image starts a fresh recognition result. |
| Review / editor | Display the source crop and the recognized equation in a labeled field. If unreadable, allow manual input with the crop visible. Enable Solve on nonblank input. | Adjust crop or return Home. The reviewed draft stays available within the visit. |
| Solving | Show the submitted value and a real pending state. Back to equation allows an edit. | After an interruption, show the retained equation and Retry or Edit. Only the current request may replace the current view. |
| Result | Display the confirmed expression, all roots, then the first transformation with its reason. Show next step on demand. | Edit returns to the submitted value. New equation explicitly starts an empty task. Inputs outside the fixture set have a labeled fallback. |

**Worked content.** Typing, importing or photographing the linear sample should yield x = 4. Subtract 3 from both sides to preserve equality and isolate the x term, leaving 2x = 8. Dividing both sides by 2 gives x = 4. A misread 2x − 3 = 11 instead gives x = 7. That difference makes sign correction testable. For x² − 5x + 6 = 0, the fixture explains that expanding (x − 2)(x − 3) gives the original polynomial and uses the zero-product rule to give both 2 and 3. Other valid derivations meet the scope.

## Repeat the operator check

Start each matched run on fresh Home with the same input and the same viewport. Toggle **Compare camera-first Home** under Reviewer controls for B. Follow the same task through its first reason and record controls used, submitted expression, answer and explanation. Count each route once per variant. Keep interruption and accessibility checks separate.

| Check | What to do | Expected distinction |
|---|---|---|
| Correct a meaningful recognition error | Select the worksheet, review, change − to +, visit Adjust crop, return, solve. Repeat with the unreadable fixture and manual entry. | Both return to the manually entered + expression and yield 4. Leaving the recognized − unchanged yields 7. |
| Recover without camera access | Deny permission, continue by typing. Cancel a picker with a draft already present. | Same reachable result after denial. Cancellation restores the preceding draft. |
| Retry and edit during a delay | Simulate offline, submit, restore service and retry. Separately submit, immediately return and edit the equation. | One result for the retained value. An old response cannot overwrite the edited question. |
| Test a second family | Type the quadratic and open the next step. | Both valid roots and an equality-preserving derivation. |
| Access and resumption on Android | Check actions with TalkBack, a large font and the keyboard open. Background and return with a corrected sign. | Spoken math, understandable status changes, source and edit reachable, no covered field or unintended reset. This needs the rebuild. |

Phase 4 should use the real equation, symbols, light/dark worksheet backgrounds and error text to establish hierarchy, typography and physical target sizes. The prototype simulates crop, permissions, recognition and known answers. It does not implement OCR or a general solver. Healthy reference service, use by learners, native accessibility and persistence across process death are open. [Fresh operator results](../../research/03-ux-behavior.md)

**Operator result.** On 27 November, an independent reviewer exercised all three routes in both layouts at 390 × 844 CSS pixels. All six fixture runs reached the correct linear answer and first reason. The first revision lost a manual correction on re-entering crop. The revised prototype preserved the correction for the same image, cleared it on replacement, and passed the corrected/unreadable replays plus the quadratic check. Reopening the page cleared the in-memory draft. These results establish the behavior of this fixture.
