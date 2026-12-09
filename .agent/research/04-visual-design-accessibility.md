# Phase 4 · Visual design and accessibility

27 November 2026 · The reopened review is complete for the scoped mobile handoff. See the [decision-level source and integration record](04-specialist-coverage.md) and the [separate isolated trial ledger](03-04-isolated-trials.md). [Standalone skill](../../.agents/skills/mobile-visual-accessibility/SKILL.md) · [Verification guide](../../.agents/skills/mobile-visual-accessibility/references/verification.md) · [Rendered pilot and replay](../cases/first-app/visual-handoff.md)

**Decision.** Given an agreed mobile task, choose a visual system that makes the content, controls and changing states legible and operable. Deliver a representative specimen, reproducible type and color roles, asset provenance, and an evidence ledger. An approved brand is an input. A fresh brief may require comparing two compositions.

## Which guidance governs which decision?

| Source and authority | How the operator uses it | Evidence boundary |
|---|---|---|
| W3C Recommendation · [WCAG 2.2](https://www.w3.org/TR/WCAG22/), [minimum contrast](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html), [target size](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html) | Check relevant web text against unrounded 4.5:1 or 3:1 thresholds. Inspect the clickable rectangle and exceptions under SC 2.5.8. Check keyboard order, focus visibility, reflow, names and error identification. | WCAG uses CSS pixels for web targets. A passing contrast pair establishes one property of tested colors. |
| W3C Group Note · [WCAG2ICT](https://www.w3.org/TR/wcag2ict-22/) | Translate relevant concepts to non-web software and name the OS, text scale and input method. | Informative guidance. Browser evidence leaves native behavior open. |
| Google · [Android accessibility principles](https://developer.android.com/guide/topics/ui/accessibility/apps), [accessibility testing](https://developer.android.com/guide/topics/ui/accessibility/testing), [Material 3 roles](https://developer.android.com/develop/ui/compose/designsystems/material3) | Separate visible glyph from touch area, design toward 48 × 48 dp, pair foreground and surface roles, label each action and replay edits with TalkBack. | Android guidance. Hit areas, IME insets, text scaling and spoken math need a running Android build. |
| Apple · [UI Design Tips](https://developer.apple.com/design/tips/), [Accessibility HIG](https://developer.apple.com/design/human-interface-guidelines/accessibility) | Design comfortable 44 × 44 pt interaction regions. Allow Dynamic Type to change geometry, then check VoiceOver traversal and action names. | iOS points and web CSS pixels are different units. Largest supported text and actual labels need a native specimen. |

## Illustrated resources to study alongside UXPeak

These primary resources answer different design questions. Public material reviewed is linked directly. The earlier [UXPeak book study](uxpeak-playbook.md) covers the supplied book. No paid course or paid chapter from the following authors was used.

| Resource and access | What to study | Exercise in a new app |
|---|---|---|
| Adam Wathan and Steve Schoger · [Refactoring UI](https://refactoringui.com/) · paid illustrated book, [public worked example](https://refactoringui.com/previews/labels-are-a-last-resort) | The closest match for before/after visual redesign. The public example demonstrates how a value, its format and surrounding information can establish hierarchy. | Compose the same record twice. Try giving a meaningful value more emphasis than a repeated caption. Retain explicit field labels for input, ambiguous data and assistive use. |
| Erik Kennedy · Learn UI Design · [free illustrated design lesson](https://www.learnui.design/blog/7-rules-for-creating-gorgeous-ui-part-2.html) | Inspect image/text combinations, emphasis and de-emphasis, type weight and spacing. The examples show several treatments for the same visual problem. | Use a bright and a dark photo under the identical text. Compare a separate solid caption area with an overlay. Check the weakest contrast and whether the image detail needed for the task survives. |
| Heydon Pickering · Inclusive Components · free [Cards](https://inclusive-components.design/cards/) and [Toggle Buttons](https://inclusive-components.design/toggle-button/) chapters | Worked examples progress from a visual component to markup, keyboard interaction, control naming and state. Study what happens when a card contains a second action. | Build an event row with a details link and a Save control. Traverse them independently, toggle with the keyboard and verify that words or shape carry the state in grayscale. |
| Matthew Butterick · [Practical Typography](https://practicaltypography.com/typography-in-ten-minutes.html) · readable online, including [line length](https://practicaltypography.com/line-length.html) | Study typeface, size, leading and measure together. Compare what happens to reading rhythm when one changes. | Set one realistic paragraph, one long bilingual title and one domain-specific string in the chosen family and fallback. Enlarge text and check the line breaks and distinguishable glyphs before fixing dimensions. |

**Selecting a resource.** Start with Refactoring UI for a functional screen that still looks generic. Use Kennedy for text competing with imagery, Butterick for difficult reading or type selection, and Pickering when a polished component has ambiguous interaction or assistive behavior. These sources generate candidate designs. The official guidance and the actual artifact supply the acceptance checks.

## Existing skill comparison

| Source inspected | Useful procedure | Reuse and dependency decision |
|---|---|---|
| Local [UXPeak Design Review](../../.agents/skills/uxpeak-design-review/SKILL.md) at repository revision 9c73219 | Compare alternatives with identical content and identify what draws attention first. | Use the original for an extended review when available. Phase 4 includes an independently executable composition step and handles approved identities without reopening brand selection. No source PDF or sibling install required. |
| Paul Bakaus · Impeccable [typeset procedure](https://github.com/pbakaus/impeccable/blob/2fc5e1459efbbf06d92c7306517c286bf12490cf/skill/reference/typeset.md) · Apache-2.0 | Inspect existing constraints, typography roles, contrast in hierarchy and rendering at realistic sizes. | Adapt the questions into a small type specification and real-string stress test. The upstream procedure uses other project context and platform references. Its command chain and text are outside the distributed package. |
| Addy Osmani · [Accessibility skill](https://github.com/addyosmani/web-quality-skills/blob/afa8da942115f2961fdbfa80807ea0b232ff6c00/skills/accessibility/SKILL.md) · MIT | Its [form examples](https://github.com/addyosmani/web-quality-skills/blob/afa8da942115f2961fdbfa80807ea0b232ff6c00/skills/accessibility/references/A11Y-PATTERNS.md) show visible associated labels and programmatic descriptions. | Bundle the form-label section and its MIT license. Invoke for an HTML input, then validate name, description, error and return focus. Keep the full web audit outside the package. An iOS schedule can skip this branch. |

## Fresh operator trials

Each operator started in a new agent context. The control and guided math runs received the same brief and [original editor screenshot](../cases/first-app/evidence/2026-11-27/comparison/math-type.png). The two guided operators received isolated copies of this skill and were instructed to use only those inputs, without network, sibling skills, the original books, research or expected outcomes.

**Math brief for replay.** Design review after image capture. The crop shows 2x + 3 = 11 while the recognition field shows 2x − 3 = 11. A designer suggests normal helper text in #777777 on white, a 24-unit crop icon and a handwriting font of unknown origin. Consider an open keyboard. The artifact is HTML for a future Android app.

| Trial | Actual result |
|---|---|
| Math, unaided | Caught the near-threshold gray, separated the crop glyph from its Android hit area, chose a system font and reserved device checks. Proposed a review screen. It did not compare compositions on the same task or supply a reusable spacing system and asset register. |
| Math, with the isolated skill | Chose crop-first for recognition and field-first for typed entry. Supplied geometry, type roles, fallback, asset treatment, a keyboard-reachable order, crop return, invalid expression recovery and a verification ledger. Calculated #777777 at 4.4781:1 and #595959 at 7.0047:1 on white. Described a 48 CSS px prototype target and 48 dp Android target separately. Marked actual geometry and native behavior unverified. |
| Festival schedule, with the isolated skill | Preserved an approved editorial identity. Used two full bilingual titles and a missing poster, a 44 pt Save control, visible Save/Saved words and different bookmark shapes. Calculated light-theme role ratios, specified the VoiceOver route and separated offline persistence and Dynamic Type checks from the written proposal. The result requires no camera, OCR or maths-specific flow. |

The unaided run already caught the key numeric accessibility issue. On this comparison the skill's visible contribution was a reproducible design handoff and a platform-specific evidence record. Two guided desk trials do not measure the quality of all future outputs or audience preference. The [case replay](../cases/first-app/visual-handoff.md) additionally exercised an actual HTML implementation.

**Independent specimen replay.** A fourth operator used the isolated guide to exercise the rendered Android-targeted HTML fixture. The first pass found an applied crop choice that disappeared from the accessibility tree when the disclosure closed. We added a persistent summary, explicit option states and a close/reopen/reverse check in the skill. The operator reran the corrected fixture using the updated isolated guide. Both choices reported the expected states, focus returned to the summary, and the corrected equation survived the round trip. Physical Android testing remains open.

**Standalone and reopen checks.** Validate the skill front matter, resolve its local references inside a copied folder, compare the bundled excerpt and license to the pinned upstream, and exercise the local calculator on a threshold edge, black/white, identical colors and invalid input. Reopen if the platform guidance changes, an operator needs an omitted dependency, the design fails with a new script or display setting, or assistive use exposes a missing state or action.

The [Emil Kowalski skill study](04-emil-design-engineering.md) adds a field-level stress test on the worksheet specimen and a guide to the 20 upstream procedures.

For an open aesthetic brief, see the [Apple design study and independent designer-brief trial](04-apple-design-and-art-direction.md).

## Source coverage audit

27 November 2026 · Initial reopening, before the [decision-level redo and dispositions](04-specialist-coverage.md). The earlier closeout established package validity and successful operator trials on selected tasks. It did not establish independent search coverage or a package-to-test trail for all material methods. The user supplied the Emil collection after the initial shortlist. Its 20 entries have research dispositions. The apple-design adaptation has a package route and operator trial. Prototype comparison and content stress have case replays. Other relevant interaction methods still require an inclusion or deferral decision and an isolated replay if included.

**Independent discovery pass.** Searched by mobile UX, motion and gesture design, visual design systems, screen-reader accessibility and Android visual testing. Cross-checked web discovery against GitHub repository searches sorted by stars using “design skills topic:agent-skills”, “design engineering animation skills” and “mobile accessibility agent skills”. The ranked results included unrelated repositories and the narrow queries missed relevant candidates found by the broader search. Inspected original files at the revisions below. These are screened candidates. None of these four screenings counts as integration or an operator test.

| Original procedure | Concrete contribution considered | Disposition from this pass |
|---|---|---|
| [UI UX Pro Max design-system](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/11ca2b3bdd555649f278ee348c32a9302b24dcf1/.claude/skills/design-system/SKILL.md) | Maps primitive tokens to semantic roles and component specifications. | Compare against the current visual handoff using two components and a theme change. |
| [wshobson interaction design](https://github.com/wshobson/agents/blob/c96b5f6552dba32e4492307493ee613581430715/plugins/ui-design/skills/interaction-design/SKILL.md) | Distinguishes loading, gesture, feedback and state-transition patterns. | Compare with Emil on the same interruption and reduced-motion task before selecting a procedure. |
| [TalkBack](https://github.com/almasumdev/awesome-mobile-accessibility-agent-skills/blob/c39121f6e8222197f94e9f4de2440ea01af4aa39/.github/skills/screen_readers/talkback/SKILL.md) | Groups semantics, announcements and custom actions for Android. | Check the candidate against Android guidance. Record separate evidence for an operator specifying a replay and for a person actually hearing TalkBack. Check the repository’s separate terms for text and code before redistribution. |
| [Flutter Android visual testing](https://github.com/lukas-hinterleitner/visual-app-skills/blob/632a1f75fd0ac8241e37e5e2c833497a3bdaa9f8/skills/flutter-test-android-visually/SKILL.md) | Collects device screenshots and runtime logs for a runnable Flutter change. | Defer execution to build QA. A design brief alone cannot exercise this procedure. |

**Redo disposition.** The phase operator followed the four screenings through the [decision map, independent search challenges, exact package locations and dispositions](04-specialist-coverage.md). The [isolated trials](03-04-isolated-trials.md) record the evidence for each replay and its limits. The supported scope is the documented mobile design handoff.
