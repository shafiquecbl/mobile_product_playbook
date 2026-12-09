# Phase 8 isolated operator briefs

All scenarios other than the sourced browser observations are synthetic. Each operator received only their assigned briefs and relevant files.

## Transit

A transit app manager wants to keep a new offline ticket screen. The intended outcome is retrieving a valid ticket at the gate. The before cohort had 90/100 returning riders and 30/100 first-time riders retrieve a valid ticket. After rollout, the corresponding results are 176/200 and 5/20. These were successive weeks, patrons chose when to update, and a station closure changed the rider mix. Screen opens rose 40%. Use the before mix for the comparable result. Give the decision, reasoning, and the next test. No individual records or interviews.

## Retention

A membership app calls its product healthier if activated accounts successfully finish a second workout on exact calendar day 7 in UTC. Report as of the end of Nov 10 and Nov 12 separately; allow a full extra day after the end of each D7 window for normal late data. Four accounts A–D first completed a workout Nov 1; E and F first completed one Nov 4. A completed again Nov 8; B Nov 9; C opened on Nov 8 without completing; D completed on Nov 8 and arrived on Nov 10. E and F both completed again Nov 11. All other records arrived on their event day. Every eligible account is covered and source is complete after the grace period. Give each rate and the combined eligible result. Management wants to treat the later cohort as a proven improvement.

## Experiments

Give a decision for each independent experiment in a mobile booking app. Completion is a confirmed usable reservation. In A the frozen, mature server-ledger extract covers every assigned independent account, one booking opportunity each, at a single prespecified fixed-horizon read. Constant 50:50 randomization. Control 800 completions for 2,000 accounts assigned (1,000 rendered); candidate 960 for 2,000 assigned (1,600 rendered). All successes rendered. Required 95% lower bound for practical gain is +3 percentage points. Preplanned guardrail increase in duplicate bookings has a valid 95% upper bound +0.2 points, maximum allowed +0.5. Same instrumentation and version; no other safety stop; next exposure is limited to this booking population.
In B a separate 50:50 fixed-horizon trial's analysis file has 900 controls and 600 candidate accounts, nominal completions 360 and 300. The assignment service has not yet delivered its ledger. Team checked ordinary intervals daily, picked the best of twenty regions and wants to stop early. Identify what to check and what would permit a decision.
In C at its planned end a separately validated trial shows uplift CI [+0.2,+1.8] points and the unchanged +3-point worthwhile threshold. Candidate costs more; all guardrails passed. In D a separate trial has [-2,+8] points on value and upper bound +1.3 points on duplicate harm with tolerance +0.5, no observed hard-stop incident. State which conclusions are warranted.

## Packet

An offline pass app wants to claim that at least 70% of all eligible attempts recovered a valid pass within five minutes of starting. All records are synthetic on the same UTC day. eligible.csv is the complete independent register of eligible attempts and pass validity; it is available at both cutoffs. Each attempt belongs to one owner. Success needs a permitted same-owner terminal retrieved event in time AND a valid pass. Invalid pass or a reliable terminal failed event establishes failure. Missing instrumentation cannot establish failure. Schema 1 supplies those terminal events; schema 2 preview is a distinct non-terminal event. Delivery may repeat. Requirements for the claim concern all attempts including non-consent. Evaluate as of 12:00 and again 12:15 using the two supplied CSVs. Explain what is known, what must be repaired and the product decision. No other data or collection permission.

## Pilot

Math Solver AI has no accessible live solver, production event export or student observations. CSV rows are saved independent browser-fixture QA runs; two local versions, same operator workflow. For each cancel route an already typed quadratic must keep its typed origin, show no photo crop and return both roots 2 and 3. For denied-select a deliberately selected worksheet proceeds to a separate review task. Treat that separately. Stakeholder's actual baseline and reasoning are unknown. Is solution display a good enough success metric? Decide what to keep/change/retest, identify evidence for comprehension and an owner question. No recruiting or network. Read the supplied CSV.

## Stories

A mobile benefits app helps residents show an annual eligibility letter offline during an inspection. Opens fell 18% after an optional shortcut. A purposive support sample contains three recent accounts. R1 needed the letter at the desk, used the shortcut, and the official accepted the signed letter without reopening. R2 got a download toast, opened the stored file at inspection, and discovered last year's letter; the official rejected it. R3 with a screen reader reached an unlabeled selector and could not choose the current letter. A QA replay confirmed that selector prevents choosing a year with a screen reader. No exposure ledger, aggregate opportunity counts, baseline validity, frequency threshold or owner interview exists. Manager assumes reduced engagement is harmful. Decide what can change now, what outcome to measure, how to distinguish explanations and when to revisit.

## Privacy

An offline notes app currently proposes to send the entire note body in an analytics event on Save. An approved synthetic test of a cloud handoff at version 2 on a shared phone produced these destination rows: permitted account A queued save s1 offline; A withdrew permission and signed out; B signed in and on reconnect the destination received s1 credited to B, containing A's note body. A separate newly permitted B save s2 reached the destination under B's scoped test key. A pre-permission save has no outgoing record. No production logs or authority to inspect user content. Prepare a measurement decision, minimal event contract, evidence required for older builds, replay cases, expected output and conditions for use of account retention.

[Pass register and event extract](08-event-packet/eligible.csv) · [Event rows](08-event-packet/events.csv) · [Browser observations](../../cases/first-app/measurement-evidence.csv)

## Coverage

An analyst wants to pool three independent reports for a new nonprofit pickup app. Give a decision and next check separately.
1. A mature freeze of a randomized account trial contains 100 eligible assignments per arm. Control has 50 known successful pickups, 45 known failures, and 5 unknowns; candidate 56, 24 and 20 respectively. Permission allows source reconciliation. The stated minimum gain is 4 percentage points. Could missing outcomes alone change this decision?
2. A different rollout randomized libraries in blocks, first 10:90, then 70:30. Only pooled account-level successes and a 50:50 planning-deck headline were supplied. A dashboard has an ordinary independent-account confidence interval and a 95% always-valid interval from an unrelated trial. A candidate-only list of people who tapped the new button defines the proposed trigger. What can be estimated, and what exactly would you obtain for a causal read and a valid stopping decision?
3. Historical Android success was 80/100 and iOS 40/100; new Android is 85/100 and iOS has zero eligible observations. Management requests an estimate at the previous population mix. A retention export from the same service uses 'on or after D7', with 40 days of follow-up on one group and 8 days on the other. State the partial results and smallest comparable readout feasible.
