# Phase 1 | Research, reuse and closure

Reviewed 27 November 2026. Scope is independent discovery of an existing mobile product, before deciding what to build. A reviewer may have a live device, prior field evidence, or only documentation.

## Sources and decisions

| Authority | What it contributes to this phase | Boundary |
|---|---|---|
| [ISO 9241-210:2019](https://www.iso.org/standard/77520.html), formal international standard | Reference for human-centred design work across the lifecycle. Keep user context and evaluation visible. | Reviewed the public abstract and current status. No clause-level compliance assessment. |
| [GOV.UK research planning](https://www.gov.uk/service-manual/user-research/plan-user-research-for-your-service) and [analysis](https://www.gov.uk/service-manual/user-research/analyse-a-research-session), practical manual | Turn an assumption into a question and separate observations from their interpretation. Start each evidence row with what happened. | This pilot is an independent walkthrough. It supplies no participant behavior or retention measurement. |
| [Design Council](https://www.designcouncil.org.uk/resources/framework-for-innovation/), design framework | Discover and define the problem before developing solutions. The output here is a bounded problem and hook for scoping. | The framework leaves specific tools and phase boundaries to the team. |
| [Teresa Torres, testing assumptions](https://www.producttalk.org/ch-10-testing-assumptions/), practitioner method | Choose a test for an assumption whose failure would change a decision. | A proposed test is a next action until executed. |

## Review of existing skills

Search focused on discovery for an existing product, assumption testing, and exploratory mobile walkthroughs. The three original repositories below cover different jobs. The operator can use the local procedure with no external installation.

| Upstream procedure and examined revision | License | Decision and effect on execution |
|---|---|---|
| Paweł Huryn, [Identify Assumptions (Existing Product)](https://github.com/phuryn/pm-skills/blob/9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef/pm-product-discovery/skills/identify-assumptions-existing/SKILL.md) | MIT | **Bundle and use.** The parent skill loads the original procedure when a feature candidate or disputed hypothesis affects scope. Its lenses expose e.g. a difference between a useful delivery badge and the feasibility of proving delivery. Output is a material risk, confidence basis, and test. [Local copy](../../.agents/skills/mobile-product-discovery/references/pm-skills/identify-assumptions-existing.md) · [License](../../.agents/skills/mobile-product-discovery/references/pm-skills/LICENSE) |
| MobileNext, [mobile automation](https://github.com/mobile-next/mobile-mcp/blob/6747dff92f61a48f2f8b4620236876f54a7779fc/skills/mobile-automation/SKILL.md) | Apache-2.0 | **Adapt the observation method.** Check the screen after a meaningful action and retain evidence for the transition. ADB and screen evidence already provided this in the pilot. Mobile MCP is an optional device adapter. |
| Callstack, [dogfood](https://github.com/callstack/agent-device/blob/7d392e62143f932444f364681498dd7623be9004/skills/dogfood/SKILL.md) | MIT | **Defer the issue-audit workflow to QA.** Discovery records a failure when it affects the task or the claim. A defect inventory answers a different question. |

## Pilot and independent checks

**Pilot.** The [Math Solver AI case](../cases/first-app/discovery-closeout.md) provided a product promise, typed and image routes ending at question checking, a successful calculator result, and incomplete server-dependent outcomes. A [matched comparison](../cases/first-app/case.md) reached the explanation in Photomath. A general study toolkit remains a credible alternative interpretation. Phase 2 can scope the promise and define what evidence a healthy solver should deliver.

**Blind desk exercise.** [RouteSlip field notes](fixtures/01-field-notes.md) include conflicting status labels, a successful offline draft, and a documentation-only comparison. The test conditions and acceptance criteria were specified before the first run. Fresh operators received only the packet and, in guided runs, the skill and its linked resources. Check for source attribution, the last verified state, independent successes, a competing hook, matched evidence boundaries, and an actionable scope/retest handoff.

- **Baseline without the skill.** Correctly withheld payroll delivery and credited draft persistence. Wrote “The two statuses leave the worker unsure” without a worker observation. Omitted a competing hook and explicit scope decision.
- **With the checklist.** Cited notes A–E, preserved the conflicting statuses and the recovered draft, proposed safe receipt keeping as a second hook, scoped draft recovery, and requested a unique receipt matched to payroll. Participant research was not a prerequisite.
- **Real-case evidence replay.** A separate operator received six existing screenshots and build/context notes without the case conclusions. It correctly attributed x = 4 to Photomath, 2 + 3 = 5 to the target calculator, and kept generated summaries, successful solving, and actual credit deductions open. This was a replay of field evidence. The operator did not perform a new device walkthrough.
- **Composition check on the bundled skill.** A fresh operator received the same packet plus one proposal: “Add a Delivered to payroll badge whenever the app shows Sent.” It opened the parent, checklist, and bundled Identify Assumptions file. It assessed all four risk areas, held the badge, and proposed matching one uniquely identifiable submission with a timestamped receiving record. It scoped draft recovery and kept the owner's reference apps unknown. This directly exercised conditional reuse.

**Closure decision.** Phase 1 is ready for local use in existing-app discovery. The tests support field-packet and screenshot-based reasoning. They do not establish cross-platform device control, user demand, or performance on every app. Reopen if an operator mistakes a signal for a completed task, a materially different input cannot be handled, or the source or bundled procedure changes. Before updating a vendored file, compare the upstream revision and license and rerun the composition check. [Executable skill](../../.agents/skills/mobile-product-discovery/SKILL.md)
