# Outlined and Tonal review

7 December 2026 · Local package and Flutter gallery · [Open the visual comparison](evidence/folio/preset-review/index.html)

Use the first selector for a Folio screen, a gallery group or an interaction state. Use the second for brightness. Select either screenshot to view the larger original.

## What changes

| Role | Outlined | Tonal |
| --- | --- | --- |
| Independent task or person card | The page colour continues through the card. A fine perimeter defines the record. | The fill defines the record. The light preset uses a white page and #F3F3F3 cards. The dark preset uses #262B28 cards on #151917. |
| Idle and selected filters | Soft grey idle pill; the selected filter adds a check and active fill. | The same selection cues. |
| Open **This week** menu | Opaque white panel in light mode, a subtle perimeter, an inset fill and check for the selected command. | The same overlay rule. The page, card and menu have distinct jobs. |
| Form and search | An outlined field uses a stronger focus edge. The focused search field is separate from its back action. | Inputs use the neutral surface with an identifiable focus edge. |
| Confirmation | The scrim separates the dialog from the sheet. The filled action commits the change and the outlined secondary action cancels. | The same action hierarchy. |

## Verification

- The iPhone 18 Pro simulator run opens Folio through its regular entry point and checks Work, the open week menu, a changed reporting period, matching People search results, the task sheet, confirmation and dismissal. Captures come from the simulator framebuffer.
- The grouped gallery covers all 131 Material widget types in this project's SDK catalogue through 134 named examples. Nine groups and 39 open or changed states render under both presets in both appearances. The [gallery inventory](evidence/preset-gallery/README.md) links each group and state. The [gallery regression matrix](../../../examples/flutter_widget_gallery/test/preset_gallery_matrix_test.dart) records group and state captures. Group images use the actual sample builders in a width-matched Flutter test harness. Interaction images mount a single sample and exercise its controls. They use the bundled fonts and image assets.
- [Theme tests](../../../packages/material_theme/test/surface_presets_test.dart) exercise palette and geometry roles, custom schemes, density, radius and contrast. [Public Material import tests](../../../packages/material_theme/test/preset_overlay_states_test.dart) inspect rendered overlays and grouped surfaces. [Preset switching](../../../examples/flutter_widget_gallery/test/surface_style_menu_test.dart) exercises selection continuity between Folio and the gallery.
- Native legacy DropdownButton and DropdownButtonFormField keep their SDK route geometry and keyboard behaviour. That route exposes colour and radius. Where its panel would blend into the page, it uses a subtle tonal fill. Modern dropdown and popup panels can draw the full edge. System-owned iOS text editing chrome follows the platform.

Flutter 3.50.1 passed all 191 package tests and 142 gallery tests. Both analyzers were clean. Folio built for the iOS simulator and for web release. The offline review contains 20 simulator views and 192 gallery renders. Both comparison images, full-image links and appearance controls were exercised in Chrome.

Expanded search honours the configured field focus stroke even when the idle field is borderless. This also applies to the original Soft Surface preset; the outer app bar stays frameless. The [focus regression test](../../../packages/material_theme/test/search_field_focus_test.dart) checks focus, blur, refocus and caller overrides.

Use the package's Material entry point for the gallery finishes. The Soft Surface preset is still the default for existing callers.
