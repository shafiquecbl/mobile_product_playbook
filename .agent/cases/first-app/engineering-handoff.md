# Math Solver AI · Engineering handoff

27 November 2026. **Ready for local implementation of the typed path. Service integration is conditional.** Start with a learner typing one equation, correcting it, seeing a correct answer and understanding the first transformation. Keep gallery and camera in the agreed milestone as dependent input routes. The first explained solve is uninterrupted and free. [Scope](first-release-scope.md) · [Interaction](ux-flow.md) · [Visual handoff](visual-handoff.md) · [Commercial decision](monetization.md)

## Inspected surface and ownership

The supplied implementation is a [worked-example HTML specimen](evidence/2026-11-27/qa/interaction-baseline.html). Its path is Home → `plainEditor` or `beginImage` → `editor` → `submit` → `result`. The fixture's `worked` table supplies three hard-coded answers. `go` advances an in-memory request counter and focuses the screen heading. The reference install showed a one-credit label and an outage. Neither source supplies a production solver protocol, target repository, agreed retention interval or successful native result.

| Fact | Proposed writer, reader and lifetime | Recovery and owner |
|---|---|---|
| Editable question, route, draft revision | Editor owns the user's current correction. Gallery/camera recognition supplies a suggestion only. A scoped local draft repository, if retention is approved, is the UI read source across process death. | Save the approved minimum before leaving. Old recognition cannot replace a newer manual edit. Cancel returns to the prior draft, preserving its route. Product/privacy owner decides retention, deletion and backups for equation and photo separately. |
| Selected image, crop and access grant | OS owns the camera/picker grant. App owns the selected reference and crop while authorized. Original image bytes are outside the solver request when only text is needed. | On revoked access, missing file, denied camera or empty recognition, offer reselect, recrop or manual entry. Keep the latest allowed edit. Check camera and gallery on a real device. |
| Submitted expression and operation | Freeze the exact corrected expression and revision for each submission. A local operation record links a result to that revision. The chosen solver owns computation and supported families. | A second tap on the same pending submit shares the intent. Editing creates a new revision. A late result may belong to the earlier record and cannot replace the newer draft. Back ends the onscreen wait. |
| Answer and explanation | Solver returns original expression, all roots and ordered, justified steps. UI reads the result only after validation and association with the pending input. | Unsupported input keeps the draft editable. On ambiguous completion retain pending/check status if supported. Never retry a billable remote call without a confirmed recovery contract. The release slice has zero product credit deductions. |

## Proposed boundary and integration gate

Use a local adapter-shaped contract until the actual integration is selected. Input example → a snapshot with draft `d1`, revision 3, operation `s1`, expression `2x + 3 = 11`. Completed example → `s1`, same revision, root 4, first transformation `2x = 8` and an explanation that subtracting 3 from both sides preserves equality. Other outcomes → unsupported input; confirmed temporary unavailability; pending/unknown (e.g. response lost); malformed or unmatched result. Keep incomplete results away from the success screen and retain the draft. A confirmed invalid submission returns the error near the input. Announce waiting and restored availability and make Edit/Retry reachable with the keyboard or TalkBack.

A local solver would own its synchronous or asynchronous result and require device correctness checks. A remote solver would require the service owner's supported inputs, authenticated account scope if applicable, examples, time bounds, limits, status lookup and deduplication or evidence of a side-effect-free recomputation. A missing reply does not establish a failed computation. No observed HTTP paths, credentials or idempotency guarantee were supplied. Separate recognition → editable text from corrected expression → solution. The contract for an image includes actual supported format/size, grant lifetime, retention and fallback when OCR is unavailable.

## Feasibility replay

Frame = 390 × 844 CSS pixels, headless Chrome 158.0.8127.88. Ran through the normal Home controls on the local specimen. To reproduce, open the linked HTML and follow each row. “Unavailable service” is the reviewer toggle. The HTML timer is 480 ms.

| Input and actions | Actual result | Implication |
|---|---|---|
| Type `2x + 3 = 11` and Solve | `x = 4`; first step says subtract 3 from both sides. | The UI can render this labeled fixture. The solver family still needs correctness evidence. |
| Edit to `x² − 5x + 6 = 0`, turn the outage toggle on, Solve, turn it off and Retry | The failure retained the exact equation. Retry showed `x = 2 or x = 3`. | In-visit recovery works on the fixture. No live request or debit occurred. |
| Submit `2x + 3 = 11`, go Back immediately and edit to `2x − 3 = 11`; wait past the timer | Editor retained the minus expression; the stale result did not appear. | Preserve this behavior across the target's real callback and storage layers. |
| Reload after editing, then reopen Type | Home offered no Resume action; the editor was empty. | The specimen has visit-only state. A durable-draft promise needs a storage decision and native process-loss replay before sign-off. |

## Implementation sequence and acceptance

1. **Mobile engineer and designer** → Trace the chosen native target from the real Home action to its existing editor, app-owned controls, repository and navigation. Supply target/build and minimum OS versions. Build typed input → fixture adapter → first explanation → Edit. Match approved labels, signed equation, scalable text, focus/announcement and keyboard insets. Do not infer Android semantics from HTML.
2. **Solver owner and QA** → Supply a supported library or staging contract and a worked corpus. Verify both roots for the quadratic, the justified linear step, additional supported inputs and `x³ = 8` as unsupported in this scope. Interrupt, edit and deliver an old callback. Accept only the correct revision; preserve usable older drafts according to the approved policy.
3. **OS integration owner** → Exercise gallery permission/reselection and capture/retake, compare the real crop/sign, correct OCR, deny permission and finish by typing. Verify across relaunch with TalkBack, real keyboard, small viewport and large text. Confirm cache or purge behavior after explicit discard. A successful typed solve unblocks testing inputs; it does not complete these two routes.
4. **Service and release owners** → Capture allowed operation category, build version, outcome and elapsed time without equations, photos or tokens. Use opaque test references to compare emitted requests with authoritative outcomes and credit movement. Stop external solving if the wrong result attaches, work leaks across identities, or a failed first solve consumes credit. Disable the affected adapter or route, preserve permitted drafts and leave manual edit accessible. Keep these production branches on hold until a service, retention decision and native replay are available.

[Open questions](boss-questions.md) · [Phase 6 research](../../research/06-engineering-handoff.md)
