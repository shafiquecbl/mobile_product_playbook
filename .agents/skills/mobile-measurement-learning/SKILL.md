---
name: mobile-measurement-learning
description: Use when a mobile team needs to define user success, assess a prototype or telemetry readout, compare cohorts or experiments, or decide what to keep, change or retest after a release.
---

# Mobile measurement and learning

Start with the decision someone can take. Identify the product choice, affected people, task opportunity, current alternative, evidence available and decision owner. A new product can enter with a brief and one observed task. An established product can enter with a register, event extract or experiment. Work offline with the supplied evidence.

1. **Define value before counting.** Use [Outcomes and decisions](references/outcomes-and-decisions.md) to write the success contract. Try to improve the proposed metric while making the actual task worse. Include the guardrail that would detect that case. Choose the horizon at which people actually need the task.
2. **Establish what was observed.** Use [Data quality](references/data-quality.md) for event design, any numerical readout, or a change in instrumentation or permission. For raw records, perform the calculation. Show the eligible count, distinct successes, confirmed failures, unknowns, exclusions and observation cutoff. Reconcile to an independent source when available. If selection or missing outcomes could reverse the decision, carry that uncertainty forward.
3. **Select the comparison.** Use [Cohorts and experiments](references/cohorts-experiments.md) for return behavior, before/after comparisons, rollout groups and randomized assignments. Compute from the supplied counts. Check eligibility, maturity, composition and uncertainty. State which inference the design supports. For a matched prototype replay, use the same task, path and inputs and identify each changed condition.
4. **Make the decision.** Apply the keep/change/retest rules in [Outcomes and decisions](references/outcomes-and-decisions.md). Name the exact behavior, measurement or rollout decision and the group it applies to. A team can keep the incumbent while retesting a candidate, or fix a verified defect while its prevalence remains unknown.
5. **Leave a reproducible handoff.** Record the evidence revision and cutoff, formula and counts, result against the decision rule, guardrail, strongest remaining alternative explanation, and learning. Identify the action owner, next check, review date or trigger and the observation that would reverse the action. Keep an owner's stated rationale separately attributable. An unanswered question remains open.

For an evidence-poor brief, deliver the metric contract, available bounded observation, and the smallest feasible next test. For a live experiment, also give the assignment unit, outcome window, absolute effect and interval, decision margin, guardrail result and scope. A missing source can limit one conclusion while other evidence still warrants action.

## Evaluate a recurring-use design

For event-driven or occasional use, define the eligible population by the next relevant event. Separate an open or reminder tap from a voluntary return that achieves the task. Compare what happens when reminders are off. Check whether the user can inspect, correct or reset accumulated preferences. Before adopting retention tactics, decide what a useful completion and a healthy stopping point look like for this product.
