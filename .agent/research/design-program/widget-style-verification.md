# Grouped widget finish audit

7 December 2026 · Flutter 3.50.1 · Soft UI for Flutter 1.2.0

[Compare any widget or open state](evidence/folio/widget-style-verification/index.html) · [Closed period field and open panel on iPhone](evidence/folio/widget-style-verification/period-field-menu.webp) · [Individual selector measurements](evidence/folio/widget-style-verification/isolated-finishes.csv)

## Scope and findings

The grouped Material gallery contains 9 sections, 134 named specimens and 131 distinct SDK widget types. The audit uses its actual registry. Constructors shown together share a specimen. The 40 additional states exercise menus, search, text editing, selection, feedback, dialogs, pickers, navigation, refresh, sorting and pagination. Component selectors apply to specific visual roles within those controls.

| Finding | Correction and replay |
|---|---|
| The closed Work dropdown retained the original field when Fields changed. Changing Menus afterwards could overwrite a dropdown field override. | Applied the resolved field decoration to both field themes. Both selectors compose on the current dropdown subtheme. In light and dark, opened both modern dropdown constructors with opposite field/menu combinations, selected Last week and checked the resulting label. Folio also changed the activity percentage. |
| Cards modified only the direct card face. Standalone list and expansion rows, tables and carousels retained their earlier surfaces. | Coordinated those subthemes while preserving selected-row cues, named card variants and explicit widget overrides. Verified joined rows, separated slices and expanded panels as well as ordinary card faces. |
| During the fix, using the global card color also changed the raw legacy button. | Kept the override scoped to card surfaces. Native expansion slices receive their own scoped fill. The isolated rendered comparisons show no change to the raw button, primary action or explicit card variants. |
| A secondary tab recreated the original pill over a custom indicator. Component finishes could also be lost across routes, and the grouped gallery lacked access to the same selectors. | Resolved the indicator from the inherited tab theme, kept the secondary default for the preset pill, and moved composition above the navigator. Both tab variants honor custom indicators; Folio and the gallery share selections. |
| Rows from the small scrolling sliver previews painted ink beyond their viewport and over subsequent gallery samples. | Scoped the native Material ink and clipping to the sliver specimen. Compared the following standalone glyphs and route buttons in the same group. |

## Verification

- Rendered the entire registry under six presets in two brightness modes with the base finish, tonal overrides and outlined overrides. The viewer contains 36 configurations, each with 134 idle specimens and 40 opened or active states.
- On Soft Surface, changed one selector at a time in both appearances. In the CSV each column records the visible pixel difference from the same base. The comparison allows a one-pixel vertical sampling shift when a preceding bordered row changes height. A surface inside a specimen can move independently of its controls, e.g. the rows below a sliver header. These measurements support the rendered review; explicit state and theme assertions establish behavior.
- Checked each selector's isolation across every preset and both appearances. Checked both override orders, named card roles, the closed and opened form dropdown and regular dropdown, and the selection result. The public package includes rendering regressions for the dropdowns and named cards.
- The README uses real Folio Work captures, field and open-menu close-ups, and two captured motion sequences. The heavy original scrolling widget preview remains available on demand.
- The widget rendering matrix is a Flutter test run. The simulator checks use the installed iPhone 18 Pro debug build. Physical-device performance and assistive technology are outside this visual audit.
- On iPhone 18 Pro, confirmed the expected group body in all 108 captures (nine groups, six presets, two appearances). Eight additional captures cover the Work period selector with opposite field and menu finishes. [Group capture log](evidence/folio/widget-style-verification/simulator-groups.tsv) · [Outlined simulator contact sheet](evidence/folio/widget-style-verification/outlined-sim.webp) · [Work selector](evidence/folio/widget-style-verification/period-field-menu.webp).
- The package passed 218 tests and the gallery passed 183. Both analyzers were clean. The release web example and iOS simulator build succeeded. The package publish dry run reported zero warnings.
