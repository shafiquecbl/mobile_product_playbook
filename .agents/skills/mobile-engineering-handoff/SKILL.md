---
name: mobile-engineering-handoff
description: Use when an agreed mobile flow needs an implementation handoff across UI, storage, services or OS capabilities, especially when state ownership, API compatibility, offline recovery or release evidence is unclear.
---

# Mobile engineering handoff

Give the next engineer one user outcome they can build and verify, the boundaries they can rely on, and a decision about what can proceed today. A handoff may authorize local development while a provider dependency stays open.

For a slice with an approved UI, carry forward the supplied reference frame, design usage guide and specimen. Translate its main action and critical state into a visible acceptance check. Preserve any documented reference-specific overrides.

1. **Anchor the slice.** State the actor, trigger, visible completion, retained work, agreed behavior and exclusions. Choose the smallest complete path through the real layers. Identify supported devices, installed client versions, and availability of the target repository, build, contract and fixtures. Mark each as inspected, supplied, proposed or unknown.
2. **Walk the implementation path.** Trace the ordinary entry through its action handler, store or adapter, dependency and return to the screen. Inspect the relevant callers, persistence reader and existing verification entry. Cite actual files and symbols. Preserve the target's conventions and behavior. With no target code, name logical responsibilities and the exact artifact its owner must supply. Use a mock to unblock local work where appropriate.
3. **Assign facts and transitions.** Use [State and recovery](references/state-recovery.md) to distinguish the authority that decides a fact, who writes it and what the screen reads. Give the user's waiting, success and recovery behavior, retained values and continuation on return. For local-only work specify the durable local commit and OS boundary.
4. **Specify each crossing.** Use [Boundary contracts](references/api-contracts.md) for checkable inputs, outputs, identity, errors and compatibility. Join client and provider around the same examples and operation identity. For an absent guarantee, name a safe interim behavior and the evidence required to enable integration.
5. **Try to disprove the riskiest promise.** Use [Feasibility and transfer](references/feasibility-and-transfer.md). If a runnable artifact is supplied, perform the smallest safe check through its ordinary entry. Compare expected with actual for each material input, including old data or an interrupted path. Identify what a local replay cannot establish.
6. **Hand off the decision.** Identify the first independently demonstrable slice, its dependencies and who implements each side. State what can be built now, what must wait, the concrete reopening evidence, and the QA checks, diagnostics and containment needed for the next phase.

## Handoff format

| Section | What the receiver needs |
|---|---|
| Outcome, evidence and target | Actor → trigger → visible result; existing entry/callers, supported versions, assumptions and exclusions. |
| State and interaction | Fact → authority/writer → UI read source → durability/owner; transition, retained draft or result, focus and recovery action. |
| Contracts and versions | Producer and consumer, fixtures, permissions, effects, compatibility and who accepts each proposed guarantee. |
| Proof and acceptance | Starting state and input → action → expected observable result and durable effect; actual result, artifact, test surface and live gaps. |
| Work sequence and decision | First complete slice, next integration gate, responsible role, stop or fallback, and evidence that changes the decision. |

A receiver should be able to answer “What happens to this person's work if the app dies here?” at each irreversible transition and demonstrate the answer using the supplied evidence.

## Transfer the approved screen into the build

Include the actual flat reference, approved frames, sample records, viewport and asset inventory with the interaction contract. For actions with a delay, distinguish touch acknowledgement, pending work and confirmed success. Specify the state owner, what survives cancellation, and the outcome when retry overlaps the first request. If a sensor or permission is required, identify a non-sensor fallback. Compare static hierarchy against a matched-size capture and transitions against a recording. A showcase board can accompany this handoff; approval uses the legible flat frame and the actual task.
