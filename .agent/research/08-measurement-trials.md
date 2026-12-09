# Phase 8 · Independent operator trials

28 November 2026. [Decision map and source dispositions](08-measurement-learning.md) · [Exact briefs and input files](fixtures/08-measurement-briefs.md) · [Saved operator readouts](fixtures/08-operator-readouts.md) · [Standalone skill](../../.agents/skills/mobile-measurement-learning/SKILL.md)

The test unit was a distinct product decision brief. Three fresh operators initially handled independent sets of briefs, one for packet/privacy, one for transit/retention/experiments, and one for pilot/stories. Another fresh operator handled coverage. Two additional operators replayed the affected briefs after repairs. They received copied skill folders, their task inputs and permission to calculate locally. Research, other phases, project history, expected results and network use were excluded by instruction on a shared host. The repeated exercises are desk tests. The pilot also has a local browser observation. The numbers below are counts of supplied units, never counts of actual app users unless a brief explicitly defines a synthetic user as its unit.

Two unaided controls preceded the skill-assisted trials. On Transit the unaided operator also found the reversal and proposed concurrent randomization. On Packet the unaided operator found both bounds and the 6/10 ceiling. These controls establish that capable operators can already solve those examples. The trials support reproducible execution of the packaged method. They do not establish average improvement over unaided AI.

## Transit

Both operators obtained 120/200 = 60% before and 181/220 = 82.27% after. Before-period weights of 1/2 for each rider type gave a comparable 56.5% after, a −3.5-point difference. First-time and returning rates each fell. The skill-equipped operator held expansion and proposed a concurrent comparison within rider types, acknowledging station closure and self-selection. Screen opens did not determine its decision.

## Packet

At 12:00 UTC the assisted operator reconciled ten eligible attempts to 1 success, 2 failures and 7 unknowns; at 12:15 it found 2, 2 and 6. A late receipt changed the lower bound, producing 10–80% then 20–80%. It counted one action despite transport and semantic duplicates, quarantined both conflicting rows, honored permission, checked the owner and terminal schema, isolated the orphan and QA traffic, and rejected the 70% claim.

**First-run omission and repair.** The operator said five more successes were required at the later cutoff, but did not check how many historical unknowns could actually be verified. Only four of the six unknowns are in the permitted group. We added a reachable-evidence check to [Check collection permission and selection](../../.agents/skills/mobile-measurement-learning/references/data-quality.md#check-collection-permission-and-selection). A fresh operator on the same raw files correctly obtained the ceiling 6/10 at both cutoffs, distinct from the possible actual upper bound of 8/10. All calculations are structural bounds on these ten attempts.

## Retention

The operator used first completed workout as entry and a completed workout on the seventh subsequent UTC date as return. It excluded a D8 completion and a D7 open. By end Nov 10, 2/4 mature entrants returned and two entrants were pending. By end Nov 12, the separate rates were 2/4 and 2/2, pooled 4/6. It declined the proposed improvement claim. It also flagged that D’s coarse receipt date is later than the nominal first-cohort grace boundary. Both requested snapshots already include D. Auditing an earlier snapshot or the promised latency would require a more precise timestamp.

## Experiments

| Independent decision | Actual operator result |
|---|---|
| A · Valid assignment, treatment changes exposure | Used 800/2,000 vs 960/2,000, +8 points, Newcombe 95% interval +4.93 to +11.05 points. The lower bound cleared +3 and duplicate harm cleared its tolerance. Kept the candidate for the tested booking audience. Rendered-only rates of 80% vs 60% would reverse the story. |
| B · Missing ledger, peeking and segment selection | Found expected counts 750/750 and Pearson statistic 60. Held the nominal +10-point claim, traced the missing assignment and proposed independent confirmation after choosing among twenty regions. |
| C · Detectable gain too small | Kept the lower-cost incumbent because the entire +0.2 to +1.8-point interval fell short of +3. |
| D · Imprecise benefit and harm | Held expansion. The benefit interval crossed the practical margin and the upper harm bound exceeded tolerance. It distinguished failure to clear safety from evidence that the actual harm exceeded the limit. |

## Privacy

From the v2 synthetic shared-phone trace, the operator identified the unauthorized stale export and incorrect owner. It recommended stopping the affected analytics path, preserving offline saves, removing note content, dropping stale grants on reconnect, and testing the outgoing payload through the destination. Included a permitted positive control, pre-permission, withdrawal, logout, shared device, reinstall and older-build checks. Account retention remained unavailable until an authorized stable mapping and coverage are demonstrated. These were proposed containment and replay actions.

## Coverage

The additional operator bounded a randomized pickup effect at +1 to +26 points with differential missing outcomes. Missingness alone could reverse the +4-point decision. It requested assignment by library and block, original probabilities and a cluster-valid interval for a separate ramp. It rejected the unrelated sequential interval and the candidate-only trigger. For missing iOS support, it kept the comparable Android change at +5 points and left the old-mix point estimate unresolved. For different “on or after D7” follow-up, it required a common end age, observation allowance and denominator.

## Stories

The operator reconstructed three recent resident experiences. It treated the wrong-year rejection and the reproduced screen-reader selector failure as specific mechanisms and recommended fixing the selector with an ordinary touch control. It proposed valid offline presentation and official acceptance per genuine inspection, identified selective support coverage and treated the manager’s interpretation as a hypothesis. A decline in opens for an annual task did not establish harm.

## Pilot

Both versions displayed answers on 2/2 cancellation routes. The candidate met the complete typed-origin and correct-roots contract on 2/2 versus 1/2. The initial operator made a material error on the separate worksheet route. It read the review field as the input that had been submitted and recommended an unnecessary solver change.

**Repair and replay.** We added a rule to [Specify the event and its owner](../../.agents/skills/mobile-measurement-learning/references/data-quality.md#specify-the-event-and-its-owner) binding a result to the revision at submission. A fresh operator given the identical six observation rows marked worksheet correspondence unknown and requested a submit-time capture. Independently, a new browser replay captured the intervening user edit on both fixtures. The submitted plus-sign equation returned 4 in each. Two displayed snapshots alone could not settle the question. When given only the new two-row extract, the replay operator resolved both plus-sign cases while preserving the original as-of answer. A separate browser control kept minus at submission and returned 7 in both fixtures. The browser evidence and learner outcome remain separately scoped. [Case and replay CSV](../cases/first-app/measurement-learning.md)

## Readiness and reopen conditions

All eight briefs reached their material decision after the two repaired branches were replayed. The release candidate and real-world measurement remain open in the pilot. Reopen the method if a new case invalidates a counting key, consent assumption, supported comparison design, threshold rule or interpretation of the observed transition. The package does not independently implement advanced statistical engines or establish that a real app's SDK, backend or learner population behaves like a synthetic fixture.

**Final distribution check.** A further fresh operator received byte-identical final package copies with the original Packet and Pilot briefs and CSVs. It independently found the 6/10 permitted proof ceiling, retained the 8/10 upper bound on actual recoveries, and marked the submitted worksheet revision unknown in the earlier six-row packet. It kept the corrected cancellation result. Both final answers are in the [operator readouts](fixtures/08-operator-readouts.md). The four distributed files passed structural validation, package-local link checks and equality checks against the trial copies. The analyst independently recomputed packet dispositions, booking interval, rider-mix adjustment and browser cancellation counts.
