# Phase 8 · Operator readouts

These are the returned English trial answers in execution groups. An initial answer may contain a rejected inference. Use the [trial assessment](../08-measurement-trials.md) for disposition and correction. The unaided transit control was returned in chat and is summarized there.

## packet-control

<details>
<summary>Returned decision</summary>

# Offline pass recovery decision

Hold the 70% claim at both cutoffs. Seven of the ten eligible attempts would need confirmed recovery. The evidence permits a true rate above or below 70% at each cutoff. It supports neither publishing the claim nor concluding that the product missed its target.

| UTC cutoff | Confirmed successes | Confirmed failures | Unknown | Possible recovery rate among all 10 |
|---|---:|---:|---:|---:|
| 12:00 | 1 | 2 | 7 | 10%–80% |
| 12:15 | 2 | 2 | 6 | 20%–80% |

The lower bound counts confirmed successes. The upper bound also counts every unknown as a possible success. These are identification bounds on the ten registered attempts. No population sampling assumption is required. At noon six more successes would have to be confirmed to publish the claim. At 12:15 five more would be needed.

## How the counts were obtained

Start with all ten registered attempts at each cutoff. Keep only production events received by the cutoff. For permitted attempts match both the attempt and its registered owner, require a schema 1 terminal event, and measure the five-minute window from the registered start to the event's occurrence. Check validity independently. Count each attempt once. All ten attempts had completed their five-minute observation window before noon.

| Attempt | 12:00 | 12:15 | Evidence and treatment |
|---|---|---|---|
| A1 | Success | Success | Valid pass retrieved one minute after starting. Two deliveries of e1 and a second ID e2 describe recovery of the same attempt. Count one success. |
| A2 | Unknown | Success | Valid pass retrieved two minutes after starting. Its sole event arrived at 12:10. Restate the later cutoff while preserving the noon result. |
| A3 | Unknown | Unknown | ID e4 carries conflicting retrieved and failed payloads. Quarantine both deliveries until the producer can resolve the conflict. |
| A4 | Failure | Failure | Same-owner schema 1 terminal failed event. A valid pass alone cannot establish retrieval. |
| A5 | Failure | Failure | The independent validator marks the pass invalid despite the retrieval event. |
| A6 | Unknown | Unknown | Valid pass with no terminal observation. |
| A7 | Unknown | Unknown | Schema 2 preview records a different action. There is no terminal recovery evidence. |
| A8 | Unknown | Unknown | The event names K1. A8 belongs to K8. Exclude the mismatched event from both owners' outcomes. |
| A9, A10 | Unknown | Unknown | The register confirms eligibility and valid passes. Telemetry permission is absent. Keep both attempts in the denominator and leave their outcomes unknown. |

A11 has no matching eligible attempt. Q0 is synthetic traffic. Neither contributes an event or an attempt to the metric.

## Repair and release conditions

- Verify conflicting-ID handling, repeat delivery and distinct IDs for the same attempt against these examples. Enforce stable event identity across retries, quarantine conflicting payloads and aggregate once per eligible attempt.
- Check the permitted event path for A6, preserve separate preview and terminal semantics across versions, validate attempt–owner binding at the producer, and reconcile unmatched production events against the register. Keep test traffic isolated. A repair to future instrumentation cannot settle past unknown outcomes by itself.
- Report event time, arrival cutoff and revisions. Measure delivery lag on permitted events before choosing any final reporting delay. A single late event establishes that the noon report can change, but it cannot establish a safe delay.
- Preserve the permission boundary. Even perfect resolution of A3, A6, A7 and A8 as successes would bring the independently confirmable total only to six at 12:15. A9 and A10 cannot be backfilled under the supplied permissions. A consenting-only calculation would answer a different product question.

**Next step →** Keep the public claim on hold and replay the permitted evidence after correcting the event defects. Revisit a claim covering all eligible attempts only when its lower bound reaches 70% using authorized evidence.

</details>

## transit

<details>
<summary>Returned decision</summary>

# Transit ticket decision

Keep the incumbent as the default and hold further expansion of the new screen while testing it. The product decision concerns whether a rider can retrieve a valid ticket at the gate. A 40% rise in opens could reflect repeated attempts to find the ticket. Count each eligible gate opportunity once, including abandoned and failed attempts. Validate presentation of a usable ticket at the gate, with failed or delayed gate passage as a guardrail.

| Rider group | Before successes / eligible | Before share | After successes / eligible | After share | After minus before |
|---|---:|---:|---:|---:|---:|
| Returning | 90/100 = 90% | 50% | 176/200 = 88% | 90.91% | −2 pp |
| First-time | 30/100 = 30% | 50% | 5/20 = 25% | 9.09% | −5 pp |
| Pooled | 120/200 = 60% | 100% | 181/220 = 82.27% | 100% | +22.27 pp |

At the requested before-period mix, before = 0.5 × 90% + 0.5 × 30% = 60%. After = 0.5 × 88% + 0.5 × 25% = 56.5%. The comparable change is **−3.5 percentage points**. The pooled gain arose as the share of returning riders increased. The after group contains only 20 first-time riders. Voluntary updating, the station closure and different weeks allow other explanations for both subgroup changes. The supplied totals describe these two weeks. Record linkage, exact dates, capture completeness and causal effects cannot be verified from them.

Next step → The transit product manager and analyst should test both screens concurrently among eligible riders at operating stations, randomly assigning by rider within prior rider-status groups, with one prespecified gate opportunity per rider. Include the first-time group in sufficient numbers, and use the same observation window and gate validation for both arms. Before exposure, agree the smallest worthwhile gain, tolerable gate-failure/delay increase, sample and end date. Reopen expansion at the planned mature read if the common-mix gain clears its margin and the gate guardrail clears its tolerance. A directly observed failed and successful offline attempt can separately diagnose repeated opens.

</details>

## packet

<details>
<summary>Returned decision</summary>

# Offline pass recovery decision

Hold the 70% claim at both cutoffs. Ten eligible attempts require at least seven confirmed successes. Even the later read establishes only two. Up to eight could have succeeded. The supplied observations support neither a pass nor a definitive miss.

| As of (UTC) | All eligible | Confirmed success | Confirmed failure | Unknown | Among resolved | Possible all-eligible success |
|---|---:|---:|---:|---:|---:|---:|
| 12:00 | 10 | 1 | 2 | 7 | 1/3 = 33.3% | 1/10 to 8/10 = 10–80% |
| 12:15 | 10 | 2 | 2 | 6 | 2/4 = 50.0% | 2/10 to 8/10 = 20–80% |

**Reproduction.** Use the supplied same-day eligible.csv and events.csv. Start with every unique registered attempt, including A9 and A10. All five-minute outcome windows are mature. Use production rows with arrival at or before each cutoff; use occurrence from registered start through five minutes later for the task window. Require permission, matching owner, a trustworthy schema 1 terminal retrieval and valid pass. Delivery can repeat; count each attempt once. Missing-outcome bounds are successes/10 through (successes + unknowns)/10. They describe this register; they are not sampling intervals.

| Attempt | 12:00 → 12:15 | Evidence |
|---|---|---|
| A1 | Success → success | e1 delivered twice with identical occurrence and transition. e2 describes that same transition. Three rows give one recovery. |
| A2 | Unknown → success | e3 occurred 09:03, two minutes after start. It arrived 12:10. Preserve the original snapshot. |
| A3 | Unknown → unknown | e4 carries incompatible retrieved and failed terminal states. Quarantine both copies pending an authoritative history. |
| A4 | Failure → failure | Reliable e5 terminal failure despite a valid pass. |
| A5 | Failure → failure | e6 retrieval returned an invalid pass according to the independent validator. |
| A6 | Unknown → unknown | Permitted, valid pass, missing terminal observation. |
| A7 | Unknown → unknown | Schema 2 preview establishes only a preview. |
| A8 | Unknown → unknown | e8 belongs to K1; register owner is K8. Credit neither K8 nor A1. |
| A9, A10 | Unknown → unknown | Valid pass, telemetry not permitted. Both remain eligible. |

**Reconciliation.** At noon 11 delivery rows had arrived, and by 12:15 all 12 had arrived. At each cutoff exclude one test row (et) and one production orphan (e9, A11). Against the unique attempt register, raw production keys before validating owner, meaning or conflicts matched six and then seven eligible attempts. The register-only counts were four (A2, A6, A9, A10) and then three (A6, A9, A10); production-only was one (A11) at both times. Within matched attempts, compatible terminal evidence plus validation resolves A1 and A4 at noon, and also A2 at 12:15. A5 is a retrieved/invalid disagreement resolved by validation. A3, A7 and A8 lack usable terminal evidence. Eight attempts had telemetry permission; their success/failure/unknown counts are 1/2/5 then 2/2/4. The two without permission have zero confirmed outcomes. Permission and offline delivery can select for different outcomes.

**Action and reversal.** The product owner holds the claim and reviews the invalid-pass path with the pass team. Guardrail = invalid passes shown as recovered per eligible attempt (one observed in ten); confirm the task with a valid pass usable offline. The instrumentation owner should replay the repeated and conflicting events, preview/terminal split, owner binding, missing feed, orphan and delayed delivery against a synthetic attempt ledger through the final query. Preserve original and revised snapshots and agree an ingestion allowance from permitted evidence. Review on repair and replay. Historical unknowns stay unknown unless already authorized evidence resolves them. Do not collect new records from non-consenting users. For the later register, at least five of the six unknowns would have to become confirmed successes to substantiate the claim; two further confirmed failures would put seven out of reach. Until then report the bounds. No product-wide effectiveness change follows from the apparent rise in the resolved-only rate.

Next step → The instrumentation owner reproduces the A3 contradiction and A8 owner mismatch against synthetic terminal records before the next readout.

</details>

## packet-replay

<details>
<summary>Returned decision</summary>

# Offline pass recovery decision

Hold the “at least 70%” claim at both cutoffs. By 12:15 UTC the records establish two timely, valid recoveries and two failures among ten eligible attempts. Seven successes would establish the claim. Even if all four unresolved, telemetry-permitted attempts succeeded, only six successes could be verified under the stated permission. The actual rate could still exceed 70%.

## Measurement and readout

Use one row per attempt in the supplied complete eligible.csv. All ten five-minute windows ended by 09:14 UTC. Include both non-consenting attempts. Read events.csv as received through each cutoff inclusive. Count a production schema-1 retrieved transition once per eligible attempt, with authorization, matching owner, a valid pass and occurrence between start and five minutes after start inclusive. A reliable failure or invalid pass establishes failure. A valid pass alone establishes only validity.

| Snapshot UTC | Eligible | Permitted | Success | Confirmed failure | Unknown | Success among known | Possible success across all eligible |
|---|---:|---:|---:|---:|---:|---:|---:|
| 12:00 | 10 | 8 | 1 | 2 | 7 | 1/3 (33.3%) | 1/10 to 8/10 (10–80%) |
| 12:15 | 10 | 8 | 2 | 2 | 6 | 2/4 (50%) | 2/10 to 8/10 (20–80%) |

The bounds assign every unknown to failure or success. The 12:15 change is a late receipt for an existing attempt. Neither the change nor either known-only rate estimates a product improvement.

| Attempt | As of 12:00 → 12:15 | Evidence and treatment |
|---|---|---|
| A1 | Success → success | Two e1 deliveries have the same immutable payload. e2 reports the same durable transition. Three deliveries contribute one recovery. |
| A2 | Unknown → success | Started 09:01, recovered at 09:03, arrived 12:10. Preserve the original noon snapshot. |
| A3 | Unknown → unknown | Two e4 rows disagree on terminal state at the same occurrence time. Quarantine both until an authoritative history can adjudicate. |
| A4 | Failure → failure | Same-owner e5 establishes terminal failure. |
| A5 | Failure → failure | e6 reports retrieval but the register marks the pass invalid. |
| A6 | Unknown → unknown | Register only; no terminal capture or proof of complete delivery. |
| A7 | Unknown → unknown | Schema-2 preview does not establish retrieval. |
| A8 | Unknown → unknown | e8 belongs to K1 while the registered owner is K8. Quarantine the attribution. |
| A9, A10 | Unknown → unknown | Registered valid passes, telemetry disallowed, no authorized retrieval evidence. |

Of 12 delivered rows by 12:15, exclude one synthetic QA row (Q0) and one production orphan (A11). By noon there were 11 delivered rows, with the same two exclusions. On the production join by attempt ID before adjudication, six roster attempts matched and four were register-only at noon. At 12:15 seven matched and three were register-only (A6, A9, A10). A11 is telemetry-only in both snapshots. The ten eligible attempts remain in each denominator.

## Repair and action

At noon six more successes were required and only five unresolved permitted attempts could potentially add evidence (A2, A3, A6, A7, A8). At 12:15 five more were required and only four remained (A3, A6, A7, A8). The optimistic proof ceiling is 6/10 at both cutoffs. These files establish only the lower bounds. Instrumentation repaired prospectively may never recover evidence about these historical attempts.

- Analytics owner should replay both snapshots against the fixed register, preserving event-time and arrival-time checks, immutable-event and business-transition deduplication, conflict quarantine and QA/orphan exclusions.
- Mobile and ingestion owners should test offline delivery and owner switching across logout and reconnect, trace the e4 contradiction, and verify a versioned terminal transition for schema 2. Accept a repair when permitted synthetic ledger attempts survive the complete reporting path once with correct owner, terminal state, validity and cutoff. Verify denial yields no transmission. Do not collect or infer individual telemetry for A9 or A10.
- Product owner should report the bounded result and withhold the population claim. Treat A5 as a confirmed invalid-pass failure and investigate the retrieval path. A proposed guardrail is the count of retrievals that return an invalid pass per eligible attempt (one confirmed in ten); previews and apparently fast retrievals could otherwise inflate apparent success. No evidence supports attributing all missing recoveries to a product defect.

Next step → replay the permitted paths with the mobile and analytics owners. A future all-eligible claim requires at least 70% confirmed timely, valid recoveries against a complete eligible register using authorized evidence. Any narrower claim must state its population and denominator.

</details>

## retention

<details>
<summary>Returned decision</summary>

# Exact calendar D7 workout return

Use one account per cohort, anchored to its first completed workout. A distinct subsequent completed workout qualifies on the seventh later UTC date, from 00:00 inclusive to 00:00 the next day exclusive. Use completion time for window membership and receipt time for the as-of snapshot. Release a cohort only after its whole D7 window and one additional UTC day have elapsed. Both snapshots use all events received through the end of the named date.

| End-of-day snapshot (UTC) | Entry cohort | Eligible | Mature | Pending | D7 returners | Mature nonreturners | Mature unknown | Mature rate |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Nov 10 | Nov 1 | 4 | 4 | 0 | 2 | 2 | 0 | 2/4 = 50% |
| Nov 10 | Nov 4 | 2 | 0 | 2 | 0 counted | 0 | 0 | Pending |
| Nov 10 | Combined | 6 | 4 | 2 | 2 | 2 | 0 | 2/4 = 50% |
| Nov 12 | Nov 1 | 4 | 4 | 0 | 2 | 2 | 0 | 2/4 = 50% |
| Nov 12 | Nov 4 | 2 | 2 | 0 | 2 | 0 | 0 | 2/2 = 100% |
| Nov 12 | Combined | 6 | 6 | 0 | 4 | 2 | 0 | 4/6 = 66.67% |

The Nov 1 D7 window is [Nov 8, Nov 9). A and D qualify. D's Nov 8 completion arrived Nov 10 and is present by the first requested snapshot. Its receipt date alone does not establish whether it arrived by the grace boundary at the start of Nov 10. B completed on Nov 9, outside D7. C opened the app without completing a workout. The Nov 4 window is [Nov 11, Nov 12), with grace through the end of Nov 12. E and F both qualify in the second snapshot. The pooled rate uses the sum of disjoint mature counts.

The later cohort's descriptive difference is +50 percentage points across just two later accounts. This comparison lacks random assignment, and ordinary variation or different workout schedules and account composition could explain the difference. It does not establish improved product health. Exact-D7 behavior can also change if workouts shift a day while weekly workout completion stays constant.

Next step → The measurement owner should retain this baseline, verify D's receipt timestamp against the declared completeness boundary, and repeat the frozen D7 read on larger, equally mature cohorts with comparable entry mix. Pair the report with weekly completed workouts to check the scheduling explanation. If a specific product change is under consideration, predeclare its worthwhile effect and use a concurrent randomized comparison before attributing an uplift to it.

</details>

## experiments

<details>
<summary>Returned decision</summary>

# Mobile reservation experiments

## A — adopt the candidate in the tested booking population

Use the frozen mature ledger at the single planned read. The independent unit is an assigned account with one opportunity to obtain a confirmed usable reservation.

| Arm | Assigned / expected | Rendered | Ledger success | Known non-success | Unknown | Success / assigned |
|---|---:|---:|---:|---:|---:|---:|
| Control | 2,000 / 2,000 | 1,000 | 800 | 1,200 | 0 | 40% |
| Candidate | 2,000 / 2,000 | 1,600 | 960 | 1,040 | 0 | 48% |

The assignment ratio matches exactly (Pearson χ² = 0, df = 1, p = 1). The effect of assignment is +8.0 percentage points, or +20% relative to control. Independent-arm 95% Newcombe score limits, using Wilson bounds with z = 1.96 on 960/2,000 and 800/2,000, give **[+4.93, +11.05] points**. The lower limit exceeds the +3-point minimum. The duplicate-booking upper bound of +0.2 points clears the +0.5-point maximum. There is no reported hard stop.

Rendering rose from 50% to 80% of assignments. A rendered-only comparison, 800/1,000 = 80% versus 960/1,600 = 60%, conditions on a step treatment affected and would reverse the descriptive direction. It cannot identify an effect among equivalent renderers. A separate triggered claim would require a common pre-effect eligibility rule, counterfactual eligibility in control, and validation of balance and the complement.

Next step → The booking product owner can expand within the stated population. Monitor confirmed usable reservations and excess duplicate bookings against the same assigned-account definition at the next mature rollout check. Reopen the decision if the benefit or guardrail ceases to clear its agreed rule.

## B — hold the decision and audit allocation and selection

At 1,500 observed accounts the expected 50:50 counts are 750 per arm. χ² = (900−750)²/750 + (600−750)²/750 = 60, df = 1, p ≈ 9.49 × 10⁻¹⁵ for independent 50:50 allocation. Compare with the protocol's SRM alert level and confirm the actual allocation scheme. The analysis file shows 360/900 = 40% versus 300/600 = 50%, a nominal +10-point difference. The missing assignment ledger leaves the true all-assigned denominators, missing outcomes and effect unresolved.

Next step → The experiment analyst should obtain the frozen eligibility and assignment ledgers, check duplicates, planned allocation by ramp or block, then compare counts by original arm at assignment, rendering, outcome capture and analysis join by build and time. Locate and repair the first unexplained loss and replay the mature all-assigned comparison. Audit guardrails and bound any unrecovered outcomes. Daily ordinary intervals do not license early efficacy stopping. Selecting the best of 20 regions also makes that region exploratory. Preserve the original fixed horizon and prespecified population if the plan remains intact; do not stop on the selected cut. If selection or early stopping determines the decision, confirm independently at a prospectively specified horizon and region, or use a prospectively valid sequential and multiplicity-controlled design. A valid decision additionally needs a prespecified practical margin and cleared harm rules.

## C — keep the incumbent at the planned end

The validated 95% interval [+0.2, +1.8] points supports positive uplift, but its upper end excludes the +3-point gain needed to justify the more costly candidate. All guardrails passed. The booking product owner should close this candidate at the planned read. Reopen with a materially changed cost or candidate and a prospectively agreed decision rule.

## D — retain current exposure and retest

The value interval [−2, +8] points permits harm and also a gain beyond +3. The duplicate-harm upper bound of +1.3 exceeds the +0.5-point tolerance. Safety cannot be cleared, and this upper bound alone cannot establish a breach. No observed hard stop was reported. Neither expansion nor a declaration that duplicates demonstrably increased beyond tolerance is supported.

Next step → The product owner should hold expansion. The analyst should determine whether the fixed horizon has been reached; use the planned mature read if still pending or a separately planned, adequately powered test if complete. Require the value lower limit to clear +3 points and the duplicate-harm upper limit to clear the +0.5-point maximum before expanding. Investigate individual duplicate incidents if reported under the existing safety rule.

</details>

## privacy

<details>
<summary>Returned decision</summary>

# Offline notes measurement decision

Change the v2 analytics path immediately. The mobile owner should disable the affected Save analytics export, remove the body from every analytics path and prevent stale queued records from being delivered after withdrawal or account changes. Keep offline saving available. Suspend account-level reports that depend on this path; route the demonstrated disclosure to the privacy owner for assessment using approved evidence. The supplied v2 synthetic destination has one stale A save credited to B with A's content, one correctly scoped permitted B save, and no outgoing record for the pre-permission save. This demonstrates a defect in the tested path. Production exposure, frequency, other builds and the effects on retention remain unknown.

**Question and unit.** For someone saving offline, did the new revision persist locally and could its owner recover it after restart? A successful cloud handoff is a separate transition. Sending an event on tap can improve Save counts as durable saves fall. Compare committed synthetic revisions against independently reopened, correct-owner test revisions; any wrong-owner attribution, private content or unauthorized transmission stops analytics use. Leave production-wide completion unresolved where eligible attempts or permission coverage are unknown.

**Minimal proposed event.** If the decision is local persistence, the storage layer emits one `save_committed` v1 only after a durable transaction succeeds. One opaque action key per genuine save and one opaque event key stable across delivery retries. Required fields are event name/version (fixed enum/integer), these opaque keys, UTC occurrence time, and a bounded producer build/platform identifier only as needed during compatibility checks. Ingestion adds UTC receipt time. Separate synthetic and production routes. The server may confirm a cloud commit under a distinct versioned transition if the decision concerns handoff; verify actual recoverability with an independent synthetic read. Count each genuine committed revision once. Deduplicate retries by event and action. Failed or cancelled commits emit no success. An account key is unnecessary for aggregate save counts. Only for separately permitted retention analysis may a purpose-scoped pseudonymous account key be bound immutably at occurrence. Authorize capture and recheck current grant and originating account at send. On withdrawal discard that grant's queue; on sign-out clear the prior account binding and discard its pending analytics. A later grant cannot revive it.

Allowlist serialized fields at source and destination. Exclude note text, titles, previews, attachments, content hashes, free text, raw URLs and direct identifiers; check SDK defaults, diagnostics, logs and session replay. Synthetic fixtures suffice for payload checks. No user note access is required.

**Replay before re-enabling.** Predeclare actions, grant changes and expected outputs in an independent test ledger. Check capture, persisted queue across restart, outgoing payload including automatic fields, actual destination/export and final report. Zero forbidden fields and zero unauthorized rows anywhere downstream; a permitted positive control must reach the destination so silence is interpretable.

| Synthetic path | Expected output |
|---|---|
| Save before permission or after denial, restart, reconnect, later grant | No queued/exported analytics from those saves. |
| A grants, saves s1 offline, withdraws, signs out, B signs in and reconnects, including restart before reconnect | Zero transmitted/exported s1 rows under any key; no remnants carrying content. Separately test withdrawal with A still signed in and sign-out/account switch without withdrawal. |
| New grant to B, successful save s2, offline queue, restart and reconnect under B | One permitted committed action in final report; scoped B key only in authorized retention test. Outgoing fields match allowlist. |
| Repeated delivery of s2, duplicate transition with different event key, genuinely new save s3 | Two distinct saves total, each credited once. Cancelled/failed commits add zero. Validate reopening after restart under the correct account. |
| Anonymous → A login, A → B on shared installation, reinstall before/after permission | No reassignment or retroactive linkage. Previously queued or unpermitted events cannot surface under the new identity. Authorized ongoing account continuity needs an explicit tested mapping; absent mapping stays unknown. |

**Compatibility and retention gate.** Inventory supported builds/SDKs, event revisions, historical queue migration and final query mappings. For each build that can still transmit, obtain actual synthetic outgoing payloads, destination rows and final counts for the matrix above, including queues created on an older build and drained after upgrade. Compare triggers with durable commits, consent defaults, owner resets, timestamps and deduplication. Keep each unverified build/period separate, and record the first trustworthy cutoff for each verified build. A successful fixed-build replay alone cannot validate past cohorts or show how many people were affected.

Use account retention only for permitted accounts in verified builds/periods after the analyst demonstrates unique, authorized, stable linkage across qualifying entry and later meaningful return, no account mixing on shared devices/reinstall, adequate observation coverage and an independent eligible denominator. Define entry once per account, qualifying later save or recovery, a task-appropriate return window with explicit UTC edges and an ingestion allowance agreed before reading rates. At cutoff report unique returners per mature eligible account, pending cohorts, and bounds for missing outcomes. A device or installation key alone supports only its own unit. Until the gate clears, use verified permitted aggregate save counts scoped to observable units where available; no account-retention figure follows from these synthetic rows.

Next step → Mobile and privacy owners replay s1 and the s2 control through the corrected destination and export and review the oldest transmitting build before reopening any affected reporting.

</details>

## stories

<details>
<summary>Returned decision</summary>

# Offline eligibility letter decision

Keep both the optional shortcut and the ordinary retrieval route available at their current scope while checking validity. Correct the accessible year selector now. The 18% fall in opens cannot decide whether residents are better or worse off.

## What happened

The supplied brief is a snapshot of three purposively selected recent support accounts and one QA replay. Dates and versions are unspecified. R1 had an inspection, used the shortcut, and the official accepted the signed letter without a reopen. R2 saw confirmation of download, then presented the previous year's file offline and received a rejection. R3 tried to choose the current year using a screen reader and was blocked by an unlabeled selector. QA independently reproduced this selection barrier. Whether R3 ultimately had an inspection or used another means to satisfy it remains unknown. The supplied stories describe neither a successful workaround for R2 or R3 nor R2's route or the cause of the stale file.

Two accounts contain documented inspection dispositions, one acceptance and one rejection. One further account confirms a selection failure. No sampling frame, exposure ledger, complete inspection roster, comparable baseline, or definition and raw counts for opens are available. Population rates, the relative safety of each route and the number of eligible opportunities missed are unknown. The manager's concern is a hypothesis given in the brief. Their underlying rationale and an agreed action threshold have yet to be established.

## Outcome and guardrails

Use one genuine inspection requiring a letter as the unit, including inspections where retrieval never starts. Count success once when the resident can present the current, signed, appropriate letter offline and the official accepts it within that inspection. Count retries and route changes within one inspection once. Track the initial route, eventual recovery and need for assistance separately. A resident can contribute another unit at a distinct inspection. At the end of the agreed inspection cycle, report accepted / all eligible inspections along with rejected or otherwise confirmed unsuccessful, unknown and still-pending counts. For closed inspections with unknown outcomes give lower and upper rates of accepted/N and (accepted + unknown)/N. If the denominator is unavailable, report documented cases only. A yearly renewal and each actual inspection give meaningful opportunities for follow-up.

Use a permitted, minimally detailed inspection record or consenting resident's recent account of the official's disposition. Permission, coverage and linkage need verification. Store bounded route, validity, access mode if voluntarily reported, and outcome categories. A controlled offline replay verifies file readiness and year selection. A toast or open cannot verify official acceptance. Monitor wrong-year presentations and rejections per eligible inspection and blocked selections among observed screen-reader selection attempts. A reproducible inability to choose the required year warrants repair immediately. A known incorrect file must never be signaled as ready for the current year. A design that forces another launch to raise opens could delay the resident while waiting at the desk.

## Decisions and checks

1. Mobile accessibility owner corrects the selector's accessible name, year values, selected state and activation. QA replays R3's task through retrieval of the current signed letter, offline, with a screen reader. Repeat with ordinary touch and with the previous year stored. Reopen the fix on any inability to identify, select and present the current year.
2. File-storage owner investigates R2 now. Seed last year's file, obtain this year's, compare the finalized stored document against the requested year and signature, then open offline by both routes, including an interrupted refresh. Inspect document selection as well as stale cache fallback. Show the year and explain when the current letter is unavailable. Only indicate readiness after verifying the intended artifact. If a route reproducibly presents a stale letter as current, contain that path and provide a verified accessible route before widening access.
3. Product owner retests the shortcut decision at the first comparable inspection opportunities after these checks. Fewer opens could mean successful direct presentation (R1), abandonment after a retrieval obstacle, or a change in capture or mix of residents due for inspection. Compare matched eligible inspection periods and the two available routes, recording shortcut availability, use, direct delivery, open capture and official disposition. Include residents who never reopened, screen-reader users and failed or unobserved attempts. Verify whether shortcut invocations bypass open tracking in a positive-control replay. Compare by pre-existing need and device/accessibility context where coverage permits. Self-selected route comparisons describe associations. If attributing an effect to offering the shortcut would change policy, plan a concurrent comparison of its availability with an intact accessible standard route, common eligibility and equivalent outcome capture.
4. Ask the owner before evaluating that comparison what baseline evidence connects opens with accepted inspections, why they expected a drop to harm residents and what loss in timely acceptance or rise in wrong-year rejection would change the decision. Review immediately on a reproduced validity or accessibility failure and again when the agreed opportunity window and outcomes mature. Keep the shortcut if the agreed acceptance and harm criteria clear. Restrict or revise it if credible route-specific evidence crosses the agreed harm margin. Missing outcomes or an unrepresentative opportunity sample call for another bounded check.

Next step → the accessibility owner and QA replay the repaired year selector with current and previous-year files available offline.

</details>

## coverage

<details>
<summary>Returned decision</summary>

# Pickup app decision record

Keep the reports separate. They describe an account trial, a library-randomized rollout, and historical cohorts. The brief supplies aggregate evidence. Freeze IDs, exact as-of times, pickup windows and guardrail results are unspecified. In each analysis, define success as a confirmed completed pickup within the agreed window. A button tap can diagnose an interaction but cannot verify the pickup.

## 1. Account trial

| Original assignment | Eligible and mature | Confirmed pickup | Confirmed failure | Unknown | Known-outcome success | All-assigned success bounds |
|---|---:|---:|---:|---:|---:|---:|
| Control | 100 | 50 | 45 | 5 | 50/95 = 52.63% | 50% to 55% |
| Candidate | 100 | 56 | 24 | 20 | 56/80 = 70.00% | 56% to 76% |

**Decision.** Hold the expansion. Missing outcomes alone allow an absolute gain as low as 56% − 55% = **+1 point**, or as high as 76% − 50% = **+26 points**. The gain stays positive in this freeze, but the **+4-point** business decision changes across those cases. These are missing-data bounds for the observed assignments. Sampling uncertainty remains separate.

**Next check.** The analyst should reconcile the 25 unresolved account outcomes against the permitted authoritative pickup records at the same cutoff, retaining all 200 assignments and recording conflicts. If x of the 20 candidate unknowns and y of the 5 control unknowns succeeded, the observed gain is 6 + x − y points. It meets the observed margin when y − x ≤ 2. Update the bounds for any residual unknowns, then assess the design-valid uncertainty against +4 and verify the agreed harm limits before the rollout owner changes exposure.

## 2. Library-randomized rollout

**Decision.** Keep exposure bounded. The supplied pooled account successes describe recorded pickup volume. Arm totals can describe crude arm rates only if corresponding eligible counts are also available. The supplied evidence cannot quantify a block-adjusted causal gain, valid assignment imbalance, or an efficacy stopping boundary. A candidate-only tap list describes selected users after treatment.

**Next check.** The experiment analyst should obtain the following linked outputs for this rollout.

1. Get the randomization protocol and one row per library with block, assignment time, original arm, eligibility, control/candidate ordering of the 10/90 and 70/30 allocations, and whether the design used fixed quotas or probability draws. Compare unique observed library counts to the actual block-specific allocation design. Reconcile assignment logs to the analysis joins before interpreting any mismatch.
2. Obtain eligible accounts, exposure, crossover, confirmed pickup, confirmed failure and unresolved counts by library, block and original arm, at a common mature cutoff. Check inclusion and missingness. Specify whether the target weights libraries equally or estimates the account-average effect. Request the intention-to-treat difference, combining within-block effects with the intended target weights, and an interval accounting for both the allocation scheme and within-library dependence. Use the original assignments for nonrenderers and crossovers.
3. Use a shared opportunity recorded before the feature can affect behavior, such as an eligible pickup screen request under identical eligibility rules in both arms. Validate that it captures controls who would qualify, audit the triggered split against the design, inspect the untriggered complement, and retain the full assigned analysis. If the opportunity cannot be reconstructed symmetrically, report the observed taps and instrument it prospectively.
4. Obtain the prospectively specified primary outcome, practical margin, guardrails and tolerances, planned horizon and sample, maturity allowance, prior look/decision history, and multiplicity or sequential stopping rules. For fixed-horizon efficacy, use this rollout’s design-valid final read. For sequential stopping, obtain **this rollout’s** prespecified, cluster- and block-valid sequential interval or boundary at the current look. Neither the independent-account dashboard interval nor the unrelated trial’s always-valid interval supports stopping here. If the efficacy stopping rule was selected after inspecting the data, arrange independent prospective confirmation. Preserve any prespecified operational harm stop.

## 3. Platform mix and retention

**Platform decision.** Report historical overall 120/200 = 60% and new overall 85/100 = 85%, a crude +25 points. In the common Android population, successful pickups rose from 80/100 to 85/100, **+5 points** descriptively. Historical iOS was 40/100. New iOS has 0 eligible accounts and its rate is undefined. At the historical 50/50 weights, historical success was 60%. New standardized success would be 0.5 × 85% + 0.5 × the new iOS rate. The missing rate leaves a logical range of 42.5% to 92.5% (change −17.5 to +32.5 points), with no identified point estimate. The Android difference also permits changes in time or who used the service.

**Platform next check.** Have the analyst verify eligibility and obtain comparable new iOS pickup and eligible counts for the same outcome window. If iOS was outside rollout scope, report Android alone and revisit the historical mix once eligible iOS observations mature.

**Retention decision.** With 40 versus 8 days of follow-up, unrestricted “on or after D7” gives one group more time to return. The supplied totals cannot yield comparable return rates.

**Retention next check.** Request distinct eligible accounts and first qualifying returns with offsets from entry, or counts rebinned to the same window. The smallest immediate common elapsed window is **[168, 192) hours** after entry, provided both groups have eight complete days plus the ingestion allowance. Apply the same meaningful return action, clock, cutoff and maturity rule to both groups. Report entrants, mature accounts, pending accounts, unknowns and distinct mature returners per group. With complete coverage, return rate is distinct mature returners divided by all eligible mature accounts, including nonreturners. Bound any unknowns. If eight days of complete data are unavailable after allowing for late reporting, wait for that watermark. A longer D7-or-later read needs a common predeclared end age and corresponding follow-up in both groups.

</details>

## pilot

<details>
<summary>Returned decision</summary>

# Math Solver AI decision

Keep the changed cancellation behavior in the browser fixture. A solution display is a diagnostic of delivery. It earns credit even when the app identifies typed work as a photo or solves a different equation. Evidence of learning requires an independent learner demonstration.

## Bounded replay

Source = supplied measurement-evidence.csv, SHA-256 786742c618fc339927daa1c23861931abb8e19b73847718c81c6acd836995b79. The cutoff is the saved six-row snapshot. No calendar time, production roster or student observations were supplied. One distinct run per (fixture, route), same operator workflow, compared only within the matching route. Each version has two eligible cancellations and one separate worksheet review. No duplicates, incomplete rows or pending fixture outcomes.

For a cancellation, count success once if by the end of that run the app resumes typed entry with no crop, retains the typed quadratic in the editor and result, and displays both roots. In each fixture two of two cancellations display answers. The stricter contract changes the verdict.

| Matching route | Original | Changed |
|---|---|---|
| Denied then cancel | Fails. Returns to photo review showing the unrelated crop 2x + 3 = 11. The editor, final quadratic and both roots are correct. | Passes. Returns to typed entry without a crop and delivers the same quadratic and roots. |
| Direct cancel | Passes. Typed origin, no crop, roots 2 and 3. | Passes with the same states and answer. |
| Denied then select | Reaches the intended photo review. The editor says 2x − 3 = 11, while the result solves the crop 2x + 3 = 11 and displays 4. | Same review transition and same disagreement. |

Cancellation success rises from 1/2 (1 confirmed failure, 0 unknown) to 2/2 (0 failures, 0 unknown), a one-route difference. The separately selected worksheet reaches review in 1/1 per build. Agreement of editable and solved equations is 0/1 in each. All six runs display an answer and a first step. The only observed change between matching runs is the denied-cancel return screen and source context. Scripted fixture behavior establishes neither live prevalence nor causal improvement in learning. The saved rows do not reveal what state the live solver would consume.

## Actions and learning check

- **Keep** the changed typed return and the existing direct-cancel and intentional photo-review behaviors. At the next candidate build the solver engineer and QA should replay the same inputs on both cancellation routes and the selected-file control. A lost typed origin, added crop, wrong equation or missing root reopens the decision.
- **Change** the worksheet confirmation path so the confirmed editable equation governs the result. At the next runnable build, QA should confirm the edited minus-sign example solves to 7 and an unedited plus-sign control solves to 4. Record the equation at confirmation and at solve in a synthetic replay to distinguish stale fixture display from an incorrect solver input. Any disagreement fails this check. The CSV supplies no evidence of this repair.
- **Retest comprehension** when authorized observation becomes possible. The product researcher should include each learner offered a qualifying problem once per study task, including partial attempts. Capture how they ordinarily solve it, observe one solver explanation, hide the answer and ask them to explain why factoring and setting each factor to zero works and solve a new analogous quadratic unaided. For example, x² − 7x + 12 = 0 has roots 3 and 4. Score reasoning plus both verified roots by the end of that task. Report demonstrated, observed unsuccessful and unavailable outcomes separately against all eligible opportunities. Score display and source/equation mismatches separately. If measuring improvement over usual practice, predefine a comparable baseline task and balance problem/order effects. Review after the first authorized observed tasks and before any learning claim. Merely rendering a correct explanation, guessing or copying roots earns no comprehension credit.
- **Open owner question.** What do students actually use today, why is that the relevant comparison, and what improvement in independently explained solutions would justify switching? The product owner has supplied neither a baseline nor rationale or threshold. Until that answer and learner evidence exist, keep any learning claim open.

Next step → QA replays the edited and unedited worksheet pair on the next runnable candidate.

</details>

## pilot-replay

<details>
<summary>Returned decision</summary>

# Math Solver AI measurement decision

Keep the changed cancellation behavior in the browser fixture. Use solution display as a delivery diagnostic. Both fixtures showed answers on 3/3 runs, yet the original returned one typed quadratic to a photo review with an unrelated crop. Display also gives no evidence that a learner understood the first step.

## Matched QA readout

The unit is one independent scripted attempt per fixture and route. For the cancellation contract, count an attempt once if it restores typed entry, shows no photo crop, preserves the typed quadratic through the result, and returns both roots, 2 and 3. Apply that rule at the end of the recorded workflow. The operator workflow, typed equation and route are matched across fixture versions. Only the fixture version varies by design. This file supplies no code diff or student sample.

| Route | Original | Changed |
|---|---|---|
| Denied, then cancel | Failed. Correct quadratic and both roots, but photo review and an unrelated linear crop. | Passed all four conditions. |
| Direct cancel | Passed all four conditions. | Passed all four conditions. |
| Denied, then select a worksheet | Photo review reached. Review showed editable 2x − 3 = 11. The result showed 2x + 3 = 11 and x = 4. | Same observations. |

Original cancel attempts = 1 success + 1 confirmed failure + 0 unknown = 2 eligible. Changed = 2 successes + 0 failures + 0 unknown = 2 eligible. The matched scripted difference was +1 passing route out of 2. Each version excludes exactly one deliberately selected worksheet from the cancellation denominator. No duplicate route/version or incomplete row was present. Source and cutoff = all six saved rows in measurement-evidence.csv, SHA-256 786742c618fc339927daa1c23861931abb8e19b73847718c81c6acd836995b79. Run timestamps, an independent submission ledger and a live baseline are unavailable. The six runs cannot estimate how often students encounter either route.

Worksheet review entry passed 1/1 per version. Which equation was submitted remains unknown on 1/1 per version. The displayed first step and x = 4 fit the plus-sign equation. An intervening edit back to plus and a stale solver input both fit the snapshots. At the next fixture replay, QA should deliberately select the synthetic worksheet, edit plus to minus and record the click-time submitted revision and resulting equation in the same attempt. With minus still present at submit, require the minus equation, x = 7 and a corresponding first step. Replay unedited plus as a control, requiring x = 4. If the result differs from the recorded submission, engineering should fix the review-to-solver handoff and replay both cases. Also replay both cancellation controls on the next fixture revision and reopen the cancellation fix if either loses typed origin, shows a crop, changes the equation or drops a root.

## Learner outcome and owner decision

For a student seeking to understand factoring, proposed success = after working through one quadratic, independently factor a fresh comparable quadratic, give both roots and explain why setting each factor to zero works. Count one first eligible attempt per learner, starting when the learner begins the original task and ending at the end of the same session. Include partial attempts in the denominator. Record observed success, observed failure and unobserved transfer separately. Rate bounds = confirmed successes / eligible starts through (successes + unknowns) / eligible starts. A copied answer or an explanation opened is insufficient evidence. No eligible student was observed here and a comprehension rate is undefined.

A proposed check for an already authorized future learner session is an unaided transfer item such as x² − 7x + 12 = 0. An observer can check the factorization, roots 3 and 4, and the student's zero-product explanation against a fixed rubric. The product owner should review that evidence alongside the current method on matched-difficulty tasks before claiming a learning gain. The immediate integrity guardrail is zero confirmed result/submission mismatches per eligible submitted task, with unknown correspondence reported separately.

**Owner question** — When a student last used their current method for this task, what did they do, what outcome told you it worked, and why would that outcome justify changing the product? The baseline, stakeholder rationale and minimum worthwhile improvement remain open. The product owner should answer before setting a launch threshold.

</details>

## pilot-replay · additional evidence

<details>
<summary>Returned decision</summary>

# Worksheet replay decision

Keep the observed plus-equation Solve behavior in both fixtures. In both fresh denied-select replays, review showed 2x − 3 = 11, the input immediately before Solve was 2x + 3 = 11, and the result used 2x + 3 = 11 with the correct answer x = 4. The new observation resolves the visible input/result correspondence for these replays. An intervening input change explains how the earlier review and result could differ. Who or what changed the input, and whether the learner intended that change, remain unknown.

| Fixture | Eligible denied-select replays | Pre-Solve input matched result and answer | Confirmed mismatches | Unknown |
|---|---:|---:|---:|---:|
| Original | 1 | 1 | 0 | 0 |
| Changed | 1 | 1 | 0 | 0 |

Count each distinct fixture revision and route once at the result. All two rows are complete, with zero exclusions. Cutoff = the saved measurement-submit-replay.csv snapshot, SHA-256 0a11bc693a5a3d83bcb9b0b9a6d74cd77f957a560b294528cc4cc7e98f5e1c11. The input was observed on screen immediately before Solve. Neither a service receipt nor an event-level link to an earlier run was supplied. Keep these two observations separate from the original six.

**Next QA action** — In each fixture, deliberately leave a synthetic minus equation in place through Solve. Capture the review edit, immediate pre-Solve input, submitted equation and result in one attempt. Require 2x − 3 = 11 → x = 7 with a corresponding first step. Use the plus equation as a control. If the input silently reverts before Solve, investigate review-state persistence. If the submitted input stays minus and the result solves plus, investigate the solver handoff.

Keep the changed cancellation behavior on the existing 2/2 passing cancellation routes (original 1/2). The new extract contains only worksheet selections. Solution display remains a delivery diagnostic. No student observations or owner baseline are available. The previously specified unaided transfer task and owner question still apply.

</details>

## final · packet

<details>
<summary>Returned decision</summary>

# Offline pass recovery decision

Withhold the “at least 70% of all eligible attempts” claim at both cutoffs. The ten eligible attempts all had a complete five-minute window. Join by attempt and owner to the independent eligibility and validity register. Count one valid, permitted schema-1 retrieval occurring within five minutes of that start and available by the UTC snapshot. Schema-1 terminal failure or independent invalidity establishes failure. All ten attempts remain in scope.

| UTC as of | Success | Failure | Unknown | Success among classified | Possible all-eligible recovery |
|---|---|---|---|---|---|
| 12:00 | A1 | A4, A5 | A2, A3, A6–A10 | 1/3 | 1/10 to 8/10 (10–80%) |
| 12:15 | A1, A2 | A4, A5 | A3, A6–A10 | 2/4 | 2/10 to 8/10 (20–80%) |

These are missing-outcome bounds, not sampling intervals. Eight attempts permit telemetry, two do not. Among the eight permitted attempts, the two snapshots give 1 success, 2 failures, 5 unknown, then 2 successes, 2 failures, 4 unknown. A9 and A10 have valid passes but no permitted retrieval observation at either cutoff. A2 occurred in time and arrived at 12:10, so only the later revision gets credit. A4 has a reliable terminal failure. A5's recorded retrieval delivered an invalid pass, a confirmed user-facing failure.

**Reconciliation.** The register contains ten unique keys. After excluding one test row (Q0), there are ten production delivery rows by noon and eleven by 12:15. On attempt key alone, six register keys have event rows at noon, seven later; respectively four and three are register-only. A11 is the single production event-only key at both cutoffs. A8 has a mismatched owner, so the same-owner matched counts are five and six. Among these, A3's two incompatible payloads under e4 invalidate that terminal record. A7's schema-2 preview proves only preview. A6 has no event. A1's three deliveries include one retry of e1 and a second ID for the same terminal transition; credit once.

**Repair and decision.** The threshold is seven confirmed successes. At 12:15 it needs five more; at most four more are observable within permission (A3, A6, A7, A8). Even perfect permitted repair reaches only 6/10. At noon the analogous ceiling is (1 + 5)/10. Actual recovery could reach 8/10, so the claim remains undecided even though current evidence cannot certify it. Preserve denial and leave A9/A10 unknown. A separately labelled permitted-only measure answers a narrower question.

**Next step →** Product owner withholds the claim. Engineering should investigate the invalid-pass path immediately and verify validity at recovery. Analytics should investigate A3 against a governing terminal record, trace A6's missing delivery, add a true schema-2 terminal signal for permitted attempts, repair occurrence-time owner binding for A8 and reconcile orphan A11. Replay these with duplicate and late-delivery controls through export; publish a new dated snapshot only when warranted. Reopen the all-attempt claim only with independently authorized evidence adequate to confirm seven valid on-time recoveries, or agree a different claim and denominator.

</details>

## final · pilot

<details>
<summary>Returned decision</summary>

# Math Solver AI decision

Keep the changed permission-denied → cancel behavior in the browser fixture and the existing direct-cancel behavior. Count one typed-quadratic task per run, through its first result. A pass requires resuming the typed equation without a photo crop and returning both roots, 2 and 3. Both versions displayed solutions on 3/3 runs. That count hides the original denied-cancel defect: both roots were correct while the screen identified a different equation from a photo.

| Saved fixture | Cancel runs | Passed | Failed | Unknown | Separate worksheet runs |
|---|---:|---:|---:|---:|---:|
| original | 2 | 1 (direct) | 1 (denied) | 0 | 1 |
| changed | 2 | 2 | 0 | 0 | 1 |

Evidence is the complete six-row measurement-evidence.csv snapshot through each recorded result. For the matched denied-cancel input, only the changed version resumed the typed screen. QA should replay both routes on the next runnable build with the same quadratic and permission paths. Reopen on any wrong origin, crop or missing root. These observations establish fixture behavior for one workflow; population frequency and native behavior are unknown.

**Retest worksheet correspondence separately.** Both selected worksheets reached review. In both, review showed editable 2x − 3 = 11, while the result solved the crop's 2x + 3 = 11 and displayed 4. The submitted revision is missing for both. An intervening edit and stale source selection each fit. QA should submit a fixed synthetic minus-sign revision without further edits, capture its value at submission, then check the result equation, first step and x = 7. Repeat with the plus-sign control expecting x = 4. Correct the solver handoff if a verified submitted revision is lost.

**Change the learning measure.** Display is a delivery diagnostic. At the next authorized learner assessment, use an unseen comparable quadratic in the same session after the explanation. Count learners who solve it independently and explain why the factorization yields the roots, divided by all eligible learners who started the task, including partial attempts. Record incomplete observations separately. A learner copying both fixture roots can raise display/completion with no transfer. Check wrong-input solutions as a guardrail and score explanation quality against a predefined rubric. No learner was observed in these files.

**Next step →** Product owner: for a recent real student task, what did the student do before using the app, and what observable improvement over that baseline would justify keeping the explanation? The owner's baseline, reasoning and decision threshold remain open.

</details>
