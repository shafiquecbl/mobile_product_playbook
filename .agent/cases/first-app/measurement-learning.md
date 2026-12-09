# Math Solver AI · Measurement and learning

28 November 2026. Keep the corrected draft-resume behavior as the browser candidate. Carry one acceptance check to engineering and keep the native release on hold. We have no production eligible-attempt register, successful live-solver baseline, learner observations or owner-stated success threshold.

## What the available evidence measures

The task is to recover the typed quadratic after cancelling a picker, confirm its origin and read its correct worked solution. Compare the same two cancellation routes in each browser fixture. A pass requires the typed editor, the saved quadratic without an unrelated crop, and both correct roots. The unit is a prespecified route run. These counts describe a small set of scripted paths with equal design weight.

| Check | Original | Corrected fixture |
|---|---:|---:|
| Answer displayed on cancellation routes | 2/2 | 2/2 |
| Typed context preserved and both roots correct | 1/2 | 2/2 |
| Denied camera → gallery cancel → Resume | Wrong source crop next to the typed quadratic | Typed editor and no crop |
| Direct gallery cancel → Resume | Pass | Pass |

The first evidence packet contains six records from the Phase 7 matched browser run. Four cover cancellation, and two cover intentional selection of a worksheet. The first packet records the equation at review and the returned solution. It lacks the value at submission. Inferring a stale-solver defect from those two snapshots would be an error. [Raw observations](measurement-evidence.csv) · [Original QA and fixture revisions](qa-release.md)

On 28 November we reran both local fixture versions in Chrome 158 at 390 × 844 CSS pixels. On the selected-worksheet route, choose Take a photo → Deny → Choose a photo → Select worksheet → Adjust frame → Review equation. The review field initially shows a minus sign. Replace it with the plus-sign equation, record the field immediately before Solve and record the returned equation and answer. Both submitted plus and returned 4. The other six browser runs comprised direct cancellation, denial/cancellation and a typed linear solve in both versions. The targeted replay establishes correspondence on these two selected-worksheet runs. [Submitted and returned values with build hashes](measurement-submit-replay.csv)

A second matched control left the minus sign unchanged at submission. On the same original and corrected hashes, both editors showed `2x − 3 = 11` immediately before Solve and both result screens showed that equation with `x = 7` (2/2). Together the two controlled inputs test both sign values against the result. All four observations used local worked examples.

## Measurement contract for the next supported build

| Decision | Observable outcome and denominator | Verification and owner |
|---|---|---|
| Can a learner recover their work? | Among eligible typed attempts entering picker cancellation, count distinct attempts that restore the same input revision and origin and deliver the verified roots and first step. Report failures and unresolved attempts. Keep direct and permission-denial paths separate. | Mobile QA repeats the same accepted inputs on the signed build and controlled service. A mismatched input, origin or answer reopens the correction. |
| Does an explanation help the learner? | A learning outcome would require an independent demonstration, such as solving a comparable unseen equation and explaining the first transformation without the previous answer visible. Proposed denominator is all eligible attempts in that defined evaluation. A rendered solution or next-step tap measures access to the explanation. | Product owner first confirms whether understanding or access is the intended outcome. If no learner evidence is available, retain this as an unanswered question. No new recruitment is required to verify browser behavior. |
| Can we trust a future baseline? | Agree the qualifying attempt, result window, cutoff, app/service versions and observation permissions before counting. Reconcile actual request/retry to returned input revision, client display and verified result. Represent verified failure and unknown separately. | Engineering and analytics can rehearse with synthetic input. For operational aggregates use permitted opaque attempt/revision keys, bounded origin/state and versions only as needed. Keep equations, photos and student identifiers out of analytics. |

A return-rate target, confidence margin and production baseline are unknown. An offline reference build, a fixed-answer web specimen and a live learner task measure different things. Preserve the direct-cancel control when promoting the candidate. At the first signed build with a working test solver, run the saved cancellation tasks end to end. Reopen on a mismatched draft or result. Compare our independently recorded outcome with the owner's rationale once supplied. [Owner questions](boss-questions.md)
