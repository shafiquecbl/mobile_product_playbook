---
name: mobile-qa-release
description: Use when a mobile build, update or prototype needs a risk-based QA run, a staged release decision, investigation of a failed gate, or a recovery plan for users already exposed.
---

# Mobile QA and release

Deliver a decision about a specific build, audience and next exposure step. Separate checks actually run from proposed coverage. A prototype can complete a design test while a store release remains on hold.

1. **Identify the decision.** Record platform, candidate/build and configuration, previous supported build, distribution route, current exposure, cutoff time and decision owner. State the changed behavior, critical user outcome and what must survive an upgrade or interruption. Decide which missing inputs block production and which local tests can proceed.
2. **Choose the device and risk matrix.** Use [Device and failure testing](references/device-failure-testing.md). Select representative usage, supported edges and the combinations where failure would most harm a person. Explain omissions, test doubles and which claims need physical hardware, assistive input, a store-delivered build or an authoritative service. Set pass conditions before executing.
3. **Run the decisive checks.** Exercise the ordinary entry point on the available build or fixture. Record exact setup, actions, interruptions, expected/actual output, durable state, authoritative effects and defect evidence. If given run histories or telemetry, inspect their actual rows. Preserve first failures, test setup failures and retries separately. Retest the precise defect, a neighboring case and a known-good control. If a dependency is absent, assign the real check and keep its result open.
4. **Evaluate each gate at the decision time.** Use [Release gates](references/release-gates.md). Bind evidence to the candidate, config, route and risk. Reconcile evidence quality, hard stops, comparison metrics and remaining uncertainty. Decide separately for each platform and audience: hold before exposure, advance one approved stage, pause/contain an active release, or resume a verified stage.
5. **Give operators an executable release and recovery handoff.** Use [Distribution and recovery](references/distribution-recovery.md). Select the actual store control for the release state; protect already-updated, offline and previous-version users. Name the responsible role, signal and next check for containment, data repair, support and resumption. A release recommendation authorizes no live rollout.

## Return the decision record

| Item | Required content |
|---|---|
| Target and scope | Build/config and route, current and proposed audience, decision time, owner. |
| Coverage and evidence | Risk → device/old data/settings → steps and expected behavior → observed result, artifact and remaining gap. |
| Defects | First failing action, user harm, frequency or attempts, severity vs scheduling priority, owner, fix/retest and disposition. |
| Gates and decision | Rule and source, matched evidence or missing input, denominator/window where relevant, decision for this next stage and residual risk. |
| Recovery | Who can still receive the build, protection for those already affected, how to verify old data and pending effects, who checks when, and the condition to resume. |

## Replay the design handoff

For a visual fidelity claim, replay the same record, state, theme and viewport as the approved frame. Capture the first difference: the source design, the material delivered to engineering, or the running build. Check the primary action through acknowledgement, failure, retry and durable result where applicable. Test a contextual choice through cancel and confirm and restore focus to its trigger. Keep visual preference, successful task replay and participant evidence as distinct results.
