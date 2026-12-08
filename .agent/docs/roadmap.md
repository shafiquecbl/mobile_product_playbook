# Mobile Product Playbook — Roadmap

The Mobile Product Playbook defines eight phases from discovery to measurement. Each phase has a decision to make and a reusable skill to develop. An app case supplies evidence and exercises the method. Completing a case task advances the case. Closing a phase publishes an executable procedure that another operator can use.

| Phase | Reusable skill status | Decision the phase owns |
|---|---|---|
| 1. Product discovery | [Local skill](../../.agents/skills/mobile-product-discovery/SKILL.md) · [checklist](../../.agents/skills/mobile-product-discovery/references/checklist.md) · [research and closure](../research/01-product-discovery.md) | What is the product promising, to whom, and how far can we verify delivery? |
| 2. Product scope | [Local skill](../../.agents/skills/mobile-product-scope/SKILL.md) · [checklist](../../.agents/skills/mobile-product-scope/references/checklist.md) · [research and closure](../research/02-product-scope.md) | Which outcome belongs in the first release, and how would we know it works? |
| 3. UX and behavior | [Local skill](../../.agents/skills/mobile-ux-behavior/SKILL.md) · [checklist](../../.agents/skills/mobile-ux-behavior/references/checklist.md) · [research and closure](../research/03-ux-behavior.md) | Which interaction best supports the selected task across entry, completion, and recovery? |
| 4. Visual design and accessibility | Next | Which visual system and assets support the task in the target context? |
| 5. Monetization | Planned | Which exchange of value and which placements fit the user journey? |
| 6. Engineering handoff | Planned | What does the target project need to implement the chosen experience? |
| 7. QA and release | Planned | Which behaviors have been verified and what risks remain for release? |
| 8. Measurement and learning | Planned | What changed for users, and what should the team keep, change, or retest? |

## Skills used across phases

The [UXPeak design review](../../.agents/skills/uxpeak-design-review/SKILL.md) is available for concrete screen and flow decisions. Use it in Phase 3 for visual cues and interaction cost, in Phase 4 for visual direction and refinement, and in later phases to inspect an offer or replay a design check. It also works directly on a screen brief.

## Develop a phase

1. Start from a decision, inputs, expected output, dependencies, and handoff. Map its coverage against the [lifecycle](../plan/checklists/lifecycle.md).
2. Inspect applicable standards, official manuals, primary practitioner guidance, and original public skill repositories. Record the date, authority, relevant decision, and limits. Where no applicable formal standard exists, explain the method used. A popular practice and a verified requirement carry different weight.
3. Inspect reusable procedures before drafting a replacement. Record the revision, license, and disposition. When a procedure fits, invoke the available skill or bundle its necessary procedure with attribution and license. Specify the trigger, input, output, and fallback. For a partial fit, document the adapted step. Give a scope reason for deferrals.
4. Write the English procedure as a standalone folder in `.agents/skills/`. Keep the executable checklist, required procedures, worked guidance and any upstream license notices inside that folder. Synthesize research into decisions and checks. Keep citations and page locators optional for the operator. The workspace can route between skills. Each skill must offer a complete route from an ordinary user brief without a sibling install. App facts, screenshots and owner decisions stay in the case.
5. Exercise the procedure on case evidence. Give a fresh operator only the skill and raw inputs, with expected results withheld. Test any incorporated branch that materially changes the decision. Check both a supported outcome and an uncertain one. Record actual results and limitations, repair consequential failures, then recheck.
6. Before closing, copy each skill by itself to an otherwise empty directory. Verify its internal links and run a representative task using just that copy and the task inputs. Withhold the source book, workspace research, sibling skills and network for this check. Preserve attribution with the distributed material.
7. Close the phase when its sources, reuse decisions, operator instructions, working handoff, test results and reopen conditions are linked. Track skill status separately from app progress. Reopen when a source or dependency changes materially, a new case exposes a missed decision, or a fresh operator cannot execute the handoff.

**Roles.** The research record explains why a method was chosen. The local skill tells an operator when to run it. The checklist gives the executable steps. A separate chat can take the phase role by loading the skill and case inputs.

## Standalone check · 27 November 2026

All four current folders passed structural validation when copied separately. Each fresh operator received a single copied folder and a new brief and was limited to those inputs. The design operator also ran without consulting its source notes. These were desk exercises.

| Package | Result from the isolated task |
|---|---|
| Product discovery | Distinguished a donor's saved collection record from unverified charity receipt and used the bundled assumption procedure to assess a priority alert. |
| Product scope | Selected receipts and safe retry plus saved labels within four engineer-days. Compared the two optional candidates at 72 and 45 using the bundled formula. |
| UX and behavior | Compared inline and separate address correction and traced an incorrect apartment number through Back, edit and dispatch review using its own checklist and walkthrough. |
| UXPeak design review | Proposed a bilingual shift register for a 360px screen, a text alternative to color-only status, and a wrong-default correction test. Flagged wrapping and actual contrast for render verification. |

The initial isolation check found a workspace research link in the design package and a sibling-skill link in the behavior package. Both were removed from the executable route. Source attribution and upstream license notices remain available within the relevant folders.

The visual specialist owns `references/component-craft.md` and `references/mobile-design-usage.md`. Ship identical, ordinary-file copies of both in the whole-app skill. When either changes, compare both copies in isolation and exercise the applicable branch. See the [packaging regression](../research/design-program/skill-bundle-trials/README.md).
