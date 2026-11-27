# Workflow decisions

| Date | Decision and rationale | When to revisit |
|---|---|---|
| 2026-11-25 | Use a lightweight Markdown workflow. A root entry point, one active plan, and a reusable stage checklist let people and AI agents resume work. | If contributors repeatedly miss a step or struggle to find the next instruction during the pilot. |
| 2026-11-25 | Store reusable methods and app-specific evidence separately. In the first case, capture independent findings before comparing them with the supplied resources and the owner's rationale. | If a future case focuses on an implementation audit or has no need for an independent comparison. |
| 2026-11-27 | Track phase readiness separately from pilot progress. Maintain canonical local procedures under .agents/skills and link to their evidence and operator tests. | If another operator cannot find or execute a phase from the root instructions. |
| 2026-11-27 | Compare viable interactions on the same scoped task. Convert psychology claims into predictions and verify observable behavior independently. [Phase 3 research](../research/03-ux-behavior.md) | If a matched task favors the alternate, a reviewer finds a broken transition, or there is new learner evidence. |
