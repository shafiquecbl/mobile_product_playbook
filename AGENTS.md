# Mobile Product Playbook

Use this workspace to research, design, evaluate, and improve mobile products. Both human and AI contributors start here.

## Language and communication

Write all project artifacts in English, including plans, checklists, research notes, templates, case records, and saved questions. Use Roman Urdu and English for conversation with the user.
Keep updates short and direct. Use Hindi or Devanagari only on explicit request. For multi-task updates, show completed, in-progress, pending, and blocked items with a completed/total count. End each response with one concrete next step. Scale verification to the risk of the work.

## Start or resume

1. Use the [phase development roadmap](.agent/docs/roadmap.md) to develop or finalize a reusable skill. Read the [active plan](.agent/plan/active.md) for the current objective, case, and next action. During a discussion, focus on the question the user raised.
   Treat each skill folder as an independent distribution unit. Bundle the instructions and resources needed for its task. Apply the isolation check in the roadmap.
2. Open the relevant stage in the [lifecycle checklist](.agent/plan/checklists/lifecycle.md). Follow its method and completion check. For discovery, load the [project-local skill](.agents/skills/mobile-product-discovery/SKILL.md) and its checklist. For first-release or milestone scope, load the [Product Scope skill](.agents/skills/mobile-product-scope/SKILL.md). For a scoped interaction across entry, completion and recovery, use the [UX and Behavior skill](.agents/skills/mobile-ux-behavior/SKILL.md).
   When designing or reviewing a specific layout, form, offer, state or visual direction, use the [UXPeak design review skill](.agents/skills/uxpeak-design-review/SKILL.md) for the relevant technique. Its output feeds the current phase.
3. For a new app, copy the [case template](.agent/docs/case-template.md) into `.agent/cases/<app-name>/`. Keep evidence and decisions in that folder. Save questions for the product owner in a separate file there.
4. Reuse the [research and source register](.agent/docs/research.md). Investigate further when evidence is missing, the app context differs, or platform guidance may have changed. Record each finding's source and date.
5. When closing a stage, link its output and record the verification result in the case. Keep the next action in the active plan. If an input is missing, continue any work that can proceed independently.

## Ownership and learning

- Record significant workflow choices in the [decision log](.agent/memory/decisions.md). Keep each app's hook, screenshots, experiments, feature decisions, and stakeholder answers in its case.
- When the user corrects a coding pattern or working preference, fix the current project first, then update the [learning log](.agent/memory/learning_log.md). For a reusable personal rule, propose the smallest change to the canonical startup_repo skill. Obtain explicit approval before editing it, validate the change, and use the project's existing sync flow.
- Make Flutter code and architecture changes in the target app project. Follow its instructions and approved exceptions. Before making changes, read `~/.agents/skills/flutter/SKILL.md` and its applicable references.
