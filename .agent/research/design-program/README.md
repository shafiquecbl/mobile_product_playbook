# Mobile design research plan

**Active review · 5 December 2026** → Motion and liveliness on existing themed controls. Start from the [motion lab](motion/README.md) and the [native trial in the active plan](../../plan/active.md). Optional components follow this review.

Package research → [Material migration trial, palette, geometry and preset decisions](material-package-architecture.md).

**Current visual research** · Start with the [owner’s selected app references](reference-picks.html). Review one product category at a time. The [20-term atlas](styles/atlas/index.html) is available for the operator to interpret a reference. Keep the [Flutter library comparison](flutter-ui-libraries.md) for implementation planning.

3 December 2026 · Working research and review materials. Math Solver AI is paused. The owner reports that their boss is happy with the current design. The pilot gives us real examples of the owner's taste and the work it took to achieve the result. Each future product needs its own visual brief.

**Design workflow research · 8 December 2026** → [Seven phase branches with UXPeak and four additional creators](creator-study/README.md). The study includes original lesson timestamps, candidate procedures, a channel inventory and an audio coverage manifest.

## What the AI should be able to deliver

Given a mobile brief, collect attributable visual references, show them at comparable phone size and let the owner choose visually, including “none.” Derive a small set of concrete decisions from that choice. Translate an approved control and its behavior into a working Flutter surface. Another AI should be able to repeat the method on a product with a different character. Keep reference selection easy for someone who can recognize a well-designed interface without naming its design techniques.

| Responsibility | Decisions already covered | Research gap |
|---|---|---|
| UX and behavior | The existing skill compares actions, mental models, feedback, interruption and recovery. UXPeak contributes practical review techniques for layout, hierarchy, forms and perception. | Study real examples of how the author directs attention or explains an action. Record the predicted behavior separately from observed usability. [UX and Behavior](../../../.agents/skills/mobile-ux-behavior/SKILL.md) · [UXPeak review](../../../.agents/skills/uxpeak-design-review/SKILL.md) |
| Visual design | The existing skill includes reference selection, art direction, assets, typography, component comparisons and accessibility. The pilot retrospective records 13 feedback areas. | Show how two interfaces with the same correct layout and working controls can differ in finish. Build a visual vocabulary with paired crops and explain what transfers across products. [Visual Design and Accessibility](../../../.agents/skills/mobile-visual-accessibility/SKILL.md) · [Pilot retrospective](../../cases/first-app/design-retrospective.md) |
| Flutter design implementation | The personal Flutter skill already covers theme ownership, component reuse and accessible scaling. Previous isolated trials exercised visual craft and motion in browser fixtures. | Produce native specimens, themed controls and replayable interactions. Check what the person sees during a press, a text wrap, a reversal or a screen transition on an actual phone. [Earlier trial scope](../03-04-component-craft-trials.md) · [Flutter theming](https://docs.flutter.dev/cookbook/design/themes) |

The proposed skill families are design decision-making and Flutter implementation. Visual design bridges the two. A design handoff should contain the chosen reference, one representative screen, specifications for a consequential component and a short interaction example. The Flutter operator returns the running specimen with a screenshot and a replay for comparison. Keep the current Phase 3, Phase 4 and UXPeak procedures as the starting inventory.

## Discussion queue

Work through one decision at a time. Parallel agents can gather source material while the owner reviews one visual choice. At each deep dive, follow the [phase research and isolation procedure](../../docs/roadmap.md#develop-a-phase), including independent search beyond the initial leads.

| Order | Topic and question | Next tangible output and check |
|---|---|---|
| 1 | What makes a component feel designed? Which choices reflect the product, the owner's taste or usability? | Use the already-approved selector to show what belongs to UX, art direction, component styling and implementation. Inspect its selected state and tap transition. For a new brief with an open direction, show two comparable treatments at phone size and inside the screen. |
| 2 | Which UXPeak principles transfer to mobile decisions? | Use the [channel inventory](uxpeak-inventory.md) to study the four supplied videos and then distinct concepts across the archive. Log timestamp, observed decision, competing example and applicable skill step. Compare against the playbook and other original practitioner or platform sources. A title is a discovery lead. |
| 3 | How many useful visual directions can the same component support? | Compare card stacks, inset lists, edge-to-edge rows and type-led editorial screens. Vary fill, border, elevation or translucency independently. Compare density, imagery, icons, typography and shape on the same content. Build a small reference board showing where each treatment helps or overwhelms the task. [Surface and motion notes](surfaces-and-motion.md) |
| 4 | Which Flutter widgets can we show and customize? | Start from the [widget inventory](flutter-widgets.md). Show components with their visible states, platform, customization surface and theme limits. Demonstrate layout helpers through their effect on a screen. Track coverage against a named SDK. Compare an SDK sample with a Widgetbook use case before choosing the gallery tool. [Widgetbook](https://pub.dev/packages/widgetbook) |
| 5 | Which interactions make the UI feel responsive and continuous? | Record paired clips of press/release, selection, text or data reveal, loading, content insertion, navigation and back, scroll-linked headers and a small expressive detail. Include interruption, reduced motion and a quick repeat. Compare static vs pinned vs collapsing headers on a real task. Profile the cost of the selected effect on a representative slower handset. [Surface and motion notes](surfaces-and-motion.md) |
| 6 | What belongs in the Flutter design package? | Once two directions are illustrated, prototype one selector, field and content row under both themes. Use ColorScheme, TextTheme and component themes for standard roles; test a ThemeExtension for missing product roles. Keep semantic actions and state behavior shared. Inspect Cupertino controls separately. Compare the in-screen results in light/dark, enlarged text and RTL. Then decide which controls justify a wrapper. [ThemeExtension](https://api.flutter.dev/flutter/material/ThemeExtension-class.html) |
| 7 | Which instructions and tools help another AI deliver the approved result? | Draft a standalone Flutter design skill around reference → visual brief → theme roles → component states → phone comparison. Compare the official Flutter skills and our existing rules first. Trial it on a fresh unrelated brief with the distributed material alone. Promote reusable changes to startup_repo only with explicit owner approval. Evaluate an MCP interface only when a concrete task such as retrieving an approved component state or inspecting the running UI needs it. [Flutter AI tools](https://docs.flutter.dev/ai/tools) · [Official skill repository](https://github.com/flutter/agent-plugins) |

## Decisions to carry into the deep dives

- Translate “premium” into visible choices for the current product. The Math Solver selector offers a useful controlled example. Its fill, border weight, radius, label and circular indicator work together while the user action stays the same. Pair stakeholder preference with a separate task check. [Retrospective](../../cases/first-app/design-retrospective.md) · [NN/g research example](https://www.nngroup.com/articles/aesthetic-usability-effect/)
- Keep semantic role names stable across visual directions. Define surface, text, emphasis, typography, spacing, radius, icon and state roles after choosing a reference. The design token specification is useful if tools later need to exchange values. Verify the values in a real composition. [Flutter theme precedence](https://docs.flutter.dev/cookbook/design/themes) · [Design Tokens Community Group format](https://www.w3.org/community/reports/design-tokens/CG-FINAL-format-20251028/)
- Include accessibility, content design, empty/error states, platform conventions, touch versus visible bounds, keyboard, localization, haptics, asset quality, scroll restoration and rendering cost in the appropriate examples. Test motion where it communicates state, feedback or continuity. Record “leave still” as a valid design choice.
- Inspect the original Emil collection and Mahsa studies alongside new independent sources. Track each candidate as indexed, studied, integrated or verified when that evidence exists. Test transfer on a different content density and visual brief before standardizing a component. [Emil study](../04-emil-design-engineering.md) · [Mahsa study](../03-04-mahsa-redesigns.md) · [Design-system contribution criteria](https://design-system.service.gov.uk/community/contribution-criteria/)

## Research beyond the first surface comparison

Begin with the [design process and worked decision](design-process.md). Use the [visual language survey](visual-languages.md) and [six complete directions on one walking guide](directions/index.html) to decide what should lead the UI. The screen examples keep the same walk, time, distance, stops and action. An editorial version leads with the story, a map version with position and an instrument version with measurements. The image-led and illustrated specimens use original generated art. These are functional browser studies.

Use [the Dribbble motion study](dribbble-motion-study.md) for observed transitions. Return to the original shots for movement and timing. When the theme direction is chosen, shortlist recurring widgets in the actual app: the primary action, icon action, field, selection control, content row or card, navigation and feedback surface as relevant. Apply the theme to those controls and inspect the result in one real task before extending coverage. The complete SDK gallery is available for lookup.

## Current evidence to review

- [Compare the Home Match study against the selected reference](home-match-trial/compare.html). Switch between the rejected summary and the new editor at equal width. The [case audit](home-match-trial/visual-review.md) identifies the production instructions that changed the job, art medium and density.
- [Compare four surface finishes on a second task](styles/admission/index.html). Look at selection, validation and recovery as well as the idle screen. The broader catalogue still separates finishes, patterns of arrangement and aesthetic movements.
- [Try delayed content, input and list updates in one flow](motion/advanced/index.html). The [motion research](motion/motion-repertoire.md) records the differences between a prescribed replay, a browser result and a native-device requirement.

## What the playbook gives an operator

| Operator question | Skills and evidence |
|---|---|
| How should the product look once the placement is settled? | Mobile Visual Design and Accessibility gives the operator a matched-surface procedure in its [art direction guide](../../../.agents/skills/mobile-visual-accessibility/references/art-direction.md#compare-the-finish-of-the-same-screen). The [four-screen comparison](styles/index.html?set=surfaces) isolates finish from the layout decision. |
| Which UXPeak technique applies to this screen? | The [video-to-skill map](uxpeak-skill-map.md) records all uploads. The operator uses the portable [review skill](../../../.agents/skills/uxpeak-design-review/SKILL.md) during a design decision. |
| How should the screen respond while someone navigates, reads or changes their mind? | The [motion repertoire](motion/motion-repertoire.md) links research to mobile situations. Try the [navigation experiment](motion/navigation/index.html) and replay a canceled return. Try the [windsock](motion/wind/index.html) to compare ambient motion against a paused but still informative illustration. |
| What did an independent designer actually produce? | The [three-screen AI Home Match trial](home-match-trial/first-pass.png) and [first-pass audit](home-match-trial/design-notes.md) retain the first ImageGen result. The owner rejected the editorial treatment. The [diagnosis and retest](home-match-trial/visual-review.md) distinguish skill routing, visual preference and component execution. |

## From a chosen reference to a modern working control

Use the [named mobile styles register](named-mobile-styles.md) to identify a combination such as a minimalist utility, card-based list and localized gradient. Open the [reference inspection](craft/index.html) and [measured study](craft/README.md) to examine what the team actually preferred. Then try the [motion transfer](motion/transfer/index.html) in baseline, refined and reduced-motion modes, including an interruption. A still can establish style and hierarchy. A running control can establish how the user's action maps to feedback, cancellation and completion.

## Open the results

- [Compare ten surface treatments](styles/index.html) or [see the four additional component systems](styles/index.html?set=new). On one fixed VPN task, compare canvas, card, icon button, search field and primary action together. Switch shape separately to test whether rounded controls explain a preference. [Evidence and design notes](styles/README.md)
- [Open the dummy Flutter gallery](../../../examples/flutter_widget_gallery/README.md). Browse actual controls by public widget name, exercise their states and inspect SDK coverage. Developer layout and motion mechanisms belong in the audit. Their effects appear in component scenes.
- [Read the 23 UXPeak teaching notes](uxpeak-lessons.md) and the [whole-channel audio and transcription record](uxpeak-audio-method.md), with [coverage for each upload](uxpeak-audio-coverage.csv). Each includes an observed example and a practical check. The integration record maps lessons to executable instructions inside the distributed skills.
- [Inspect interaction and motion](surfaces-and-motion.md). Study how existing controls respond to direct manipulation, incoming data, interruption, navigation and accessibility settings.

## Next review

Shortlist the approved compositions that need shared behavior as well as theme styling. Compare the existing feedback dialogs, animated-clear search field and floating navigation. For each candidate, identify the theme roles it inherits, the behavior it owns and the inputs a consuming app supplies. Use the [approved gallery](../../../examples/flutter_widget_gallery/README.md) as the visual baseline. For a subsequent visual direction, compare the same task in the matched screens before choosing a second theme.

## Building the owner's reference collection

Organize picks by what the app does. The starting categories are utilities, education, personal finance, health and fitness, productivity, food and shopping, travel, media, social and real estate. Split a category when its tasks lead to meaningfully different screens. These are browsing groups informed by the [App Store category list](https://developer.apple.com/app-store/categories/). A screen may be useful in several groups.

The owner selects an actual screenshot or project. Show each selection and supporting study as a board of distinct screens from the same product. Look through the full presentation for a grouped view. When the screens appear separately, assemble the original views side by side and retain the creator’s source link. Save the category and a short observation from the design. A category with no pick stays open. At the start of a future app, use a supplied reference directly or show a small set of already liked screens whose content and controls fit the task, including picks from other categories. The owner can choose another reference. The operator interprets its typography, surfaces, spacing, icons and component treatment from the pixels.

## First Flutter theme and component collection

Use the approved Math Solver controls and their implemented theme as the starting material. In the existing [interactive widget gallery](../../../examples/flutter_widget_gallery/README.md), inventory each visible widget against the theme it actually reads. Inspect light and dark controls, long text, focus, disabled and selected states. Layout helpers remain visible through their effect on a screen.

- Offer a reusable light/dark Material theme that a project can adopt on its own. Allow app-level overrides for color roles, type and component themes. Check buttons, icon buttons, cards, fields, selectors, lists, app bars, menus, sheets and dialogs in context. Record separate handling for Cupertino or third-party controls with their own themes.
- Offer optional components for compositions such as the floating navigation, a search field with an animated clear action, and feedback dialogs. Use one dialog family with information, warning and error variants. Each variant has an appropriate icon, explicit title and action. Allow the consuming app to supply copy and actions. Convey meaning with text and icon as well as color.
- The [standalone Material theme](../../../packages/material_theme/README.md) powers the [approved gallery](../../../examples/flutter_widget_gallery/README.md). On 4 December 2026 the owner signed off all 39 review groups covering the 131 Material widget types in the catalogue. The optional component collection follows the motion review. Cupertino styling remains deferred.

A supporting reference can be retrieved by component across categories. In the [component finish index](reference-picks.html#component-finishes), each example identifies the surface behind the control and the visible difference in fill, edge or depth. For a new brief, show the proposed finish on one relevant control beside the chosen screen. Record approval at that scope before applying it more widely.
