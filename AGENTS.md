# Mobile Product Playbook

Use this workspace to research, design, evaluate, and improve mobile products. Both human and AI contributors start here.

## Language and communication

Write all project artifacts in English, including plans, checklists, research notes, templates, case records, and saved questions. Use Roman Urdu and English for conversation with the user.
Keep updates short and direct. Use Hindi or Devanagari only on explicit request. For multi-task updates, show completed, in-progress, pending, and blocked items with a completed/total count. End each response with one concrete next step. Scale verification to the risk of the work.

## Start or resume

For a new mobile app or a connected multi-screen brief, start with [Mobile App Design](.agents/skills/mobile-app-design/SKILL.md). It carries the brief through the design workflow and can use the specialist stages below.

1. Use the [phase development roadmap](.agent/docs/roadmap.md) to develop or finalize a reusable skill. Read the [active plan](.agent/plan/active.md) for the current objective, case, and next action. During a discussion, focus on the question the user raised.
   Treat each skill folder as an independent distribution unit. Bundle the instructions and resources needed for its task. Apply the isolation check in the roadmap.
2. Open the relevant stage in the [lifecycle checklist](.agent/plan/checklists/lifecycle.md). Follow its method and completion check. For discovery, load the [project-local skill](.agents/skills/mobile-product-discovery/SKILL.md) and its checklist. For first-release or milestone scope, load the [Product Scope skill](.agents/skills/mobile-product-scope/SKILL.md). For a scoped interaction across entry, completion and recovery, use the [UX and Behavior skill](.agents/skills/mobile-ux-behavior/SKILL.md).
   For a scoped flow ready for visual design, use the [Visual Design and Accessibility skill](.agents/skills/mobile-visual-accessibility/SKILL.md) to produce and test the screen and its design handoff. Every new mobile visual brief carries the selected reference frame and the [mobile design usage guide](.agents/skills/mobile-visual-accessibility/references/mobile-design-usage.md) through to the receiving designer or engineer.
   For free value, ads, credits and subscriptions, use the [Monetization skill](.agents/skills/mobile-monetization/SKILL.md) to decide the exchange and specify the control, recovery and launch checks.
   For an agreed mobile flow moving into implementation, use the [Engineering Handoff skill](.agents/skills/mobile-engineering-handoff/SKILL.md) to assign state, contract and recovery ownership and run the smallest feasibility check.
   For a mobile candidate, staged update or release incident, use the [QA and Release skill](.agents/skills/mobile-qa-release/SKILL.md) to run risk-based checks and recommend the next exposure or recovery action.
   For a measurement plan, cohort comparison or post-release decision, use the [Measurement and Learning skill](.agents/skills/mobile-measurement-learning/SKILL.md) to validate the outcome, count and inference before acting.
   When designing or reviewing a specific layout, form, offer, state or visual direction, use the [UXPeak design review skill](.agents/skills/uxpeak-design-review/SKILL.md) for the relevant technique. Its output feeds the current phase.
3. For a new app, copy the [case template](.agent/docs/case-template.md) into `.agent/cases/<app-name>/`. Keep evidence and decisions in that folder. Save questions for the product owner in a separate file there.
4. Reuse the [research and source register](.agent/docs/research.md). Investigate further when evidence is missing, the app context differs, or platform guidance may have changed. Record each finding's source and date.
5. When closing a stage, link its output and record the verification result in the case. Keep the next action in the active plan. If an input is missing, continue any work that can proceed independently.

## Phase research and completion

Apply these rules when developing, reopening or closing any playbook phase. The operator owns source discovery, integration and verification. Treat user-supplied sources as leads and continue the independent search.

1. **Map the decisions first.** In the phase research record, list the questions that could change the procedure or its handoff. Consider the relevant product, design, engineering, accessibility and QA perspectives. Identify specialist domains where the phase needs them.
2. **Search beyond the first useful results.** Use independent routes appropriate to the decision, including official guidance, original practitioner work, prominent public skill collections, specialist repositories and their references. Use popularity to discover candidates. Assess each candidate against the actual procedure, authority, applicability and evidence. Record the date, queries, channels and source revisions where available.
3. **Challenge coverage before ending the search.** Repeat the search using different terminology and a different professional perspective. Record what the follow-up added or duplicated. Continue while new findings could materially change the procedure. End the search when every material question has evidence or a named gap and independent follow-ups yield no consequential new method. A source count alone cannot establish coverage.
4. **Trace each reuse decision.** Report *studied*, *integrated* and *verified* separately. Studied requires inspecting the original procedure. Integrated requires an exact location in the standalone skill where an operator can identify the trigger, perform the method and check its output. Verified requires a linked isolated trial with an observed result. For duplicates, name the covering procedure. For deferrals, give the reason and the phase or condition for reconsideration.
5. **Gate the completion claim.** Give a fresh AI only the distributed skill folder and a new representative brief. Withhold the research, sibling skills, network and expected answer. Check whether the AI independently selects and applies each material branch across the trials. Record failures, repair them and replay the affected branch. Keep the phase open in the active plan while a material in-scope gap, failed trial or untested integration remains.
6. **Keep the pilot in scope.** Use the example app to test a reusable phase decision. Save follow-up experiments specific to that app in its case. On resume, return to the phase objective and outstanding evidence in the active plan.

## Ownership and learning

- Record significant workflow choices in the [decision log](.agent/memory/decisions.md). Keep each app's hook, screenshots, experiments, feature decisions, and stakeholder answers in its case.
- When the user corrects a coding pattern or working preference, fix the current project first, then update the [learning log](.agent/memory/learning_log.md). For a reusable personal rule, propose the smallest change to the canonical startup_repo skill. Obtain explicit approval before editing it, validate the change, and use the project's existing sync flow.
- Make Flutter code and architecture changes in the target app project. Follow its instructions and approved exceptions. Before making changes, read `~/.agents/skills/flutter/SKILL.md` and its applicable references.
