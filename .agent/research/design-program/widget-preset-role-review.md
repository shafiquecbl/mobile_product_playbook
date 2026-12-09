# Widget roles across gallery presets

7 December 2026 · [Compare actual Flutter renders](evidence/folio/widget-preset-audit/index.html). Choose any two presets, a group or an open state, and an appearance. Open an image at its original resolution to inspect edges and labels.

## Which part follows the preset?

| Gallery group | Follows the preset | Retains its purpose |
| --- | --- | --- |
| Buttons | Neutral icon faces and back affordances. | A filled submit action keeps its emphasis, a tonal companion is quieter, and a text action stays plain. Elevated and floating actions keep their own geometry and elevation. |
| Selection | Chips and the surface behind a standalone list row. | Checked, selected, disabled and mixed states keep their own cue. An elevated chip still has an elevated variant. A switch keeps its thumb and track. |
| Inputs | Field fill and idle edge, including the search field. | Focus, errors, slider thumbs, value labels and the current step remain identifiable. Focus frames the editor on the expanded search route. |
| Menus | Open panel fill and perimeter. A trigger chip can follow the control style independently. | Selected, checked and disabled items retain their own states. Nested navigation keeps its side arrow. The native legacy dropdown route supports less panel styling than MenuAnchor. |
| Navigation | Bar and drawer surfaces and neutral actions. | The active destination, primary and secondary tab indicators, back affordance and focus remain identifiable. |
| Surfaces | Ordinary cards, grouped list records, expansion surfaces and the table perimeter. | An explicit filled card keeps a fill; an explicit outlined card keeps an edge. Nested rows defer to their owning surface. Sort, selection, reorder and refresh keep their state treatment. |
| Feedback | Dialog, sheet, banner and snackbar backplates use their surface or overlay roles. | Primary and secondary actions retain their hierarchy. Progress shows completion; badges and semantic messages keep their meaning. |
| Pickers | Picker panels and fields follow surface/input roles. | Today, selected date, range endpoints, active time and confirm/cancel controls remain distinguishable. |
| Text editing | Context menu surfaces use the theme's overlay treatment. | Selection highlight, handles, editing commands and spelling suggestions keep their own purpose. |

The earlier Soft Surface row inherited the pale primary foreground when selected. The selected row now pairs the matching secondary-container foreground and fill in all presets. The viewer includes the tapped **selected-list-row** state alongside the idle row and each checkbox, radio and switch state.

## Why these two new combinations?

Flutter documents elevated, filled and outlined Material 3 cards, all sharing one CardThemeData. That shared class let our generic shape suppress the explicitly outlined constructor. The public Soft UI Material import now resolves named card faces independently while respecting a developer's shape and color overrides. Plain Card still uses the preset. [Flutter Card](https://api.flutter.dev/flutter/material/Card-class.html)

Radix offers surface, classic and ghost card variants. Our **Flat** experiment uses a similar quiet content surface: the ordinary record shares the canvas, while fields keep a subtle fill, menus have a perimeter, and the primary action stays filled. Flat is our composition name. [Radix Card](https://www.radix-ui.com/themes/docs/components/card)

Carbon pairs surface levels with corresponding subtle borders. Our **Layered outline** experiment pairs a contrasting filled record with a fine border, soft controls and a distinct open menu. Studio instead puts the page color inside its outlined records. The difference can be inspected in light and dark by comparing the first card in Surfaces. The package uses fixed roles, rather than Carbon's adaptive nested layer mechanism. [Carbon color and layering](https://www.carbondesignsystem.com/building-blocks/foundations/color/guidelines)

## Constructor-level review notes

- **Buttons.** The ordinary IconButton keeps a compact unfilled face. IconButton.filled is a neutral icon face in this package. IconButton.filledTonal retains its tonal variant, and IconButton.outlined its perimeter. The four floating button sizes and legacy button examples keep their action roles; ButtonBar arranges its children.
- **Selection.** Chip, ChoiceChip, FilterChip, ActionChip, InputChip and RawChip share the chip finish. A selected check, removal affordance, action and elevated variant retain their respective cues. ToggleButtons and SegmentedButton show the selection inside the group. ListTile companions adapt the row independently of the thumb, dot or check.
- **Inputs and menus.** TextField, TextFormField, InputDecorator and collapsed search share field roles. Autocomplete and SearchAnchor add independent suggestions or results. Dropdown fields, PopupMenuButton, MenuAnchor, MenuBar and submenus have a trigger and a panel. RadioMenuButton and CheckboxMenuButton also carry a selection indicator. The range value popup, stepper connectors, submenu chevron and accelerator label communicate specific information.
- **Navigation.** App bars, drawers, rails and bottom bars use structural surfaces. Destination label modes, fixed/shifting navigation, collapsing headers, page dots and animated glyphs keep their navigation behavior. A tab page itself supplies content; the selected indicator belongs to the tab control.
- **Surfaces.** Expansion panels, grouped records, table rows and merged material slices use a common outer perimeter where appropriate. Explicit child content owns its image or card. GridTileBar needs contrast against the photo. CarouselView and ReorderableListView carry scrolling or reordering behavior. Scrollbar, refresh, dividers and ink show position, separation or feedback.
- **Feedback.** Badge and CircleAvatar have status and identity roles. Determinate and refreshing progress keep their indicators. Snackbar, banner, tooltip, modal sheet and dialog each retain a recognizable container, readable text and the relevant action hierarchy. About screens and licenses use reading surfaces.
- **Pickers and editing.** CalendarDatePicker and YearPicker distinguish a selected value from today. Date and range dialogs keep their action hierarchy. InputDatePickerFormField still exposes focus and errors. SelectableText, SelectionArea, each editing or spelling toolbar and both magnifiers preserve their selection or editing function.

## Verification method

The [render and interaction tests](../../../examples/flutter_widget_gallery/test/preset_gallery_matrix_test.dart) use the grouped gallery's actual builders, a phone-width Flutter render surface, bundled fonts and local images. The test compares every named sample against the inventory and exercises actions, overlay routes, editing, selection, navigation and pagination. The viewer contains 9 groups, 134 named samples covering 131 Material widget types, and 40 interaction states per preset and appearance. Six presets × two appearances = 108 group renders and 480 state renders; identical frames share an asset. These are Flutter test captures. The iPhone 18 Pro simulator also visited the nine group tabs in both appearances for the four existing presets (72 tab views). [Soft Surface](evidence/folio/widget-preset-audit/sim-groups-soft-surface.jpg) · [Studio](evidence/folio/widget-preset-audit/sim-groups-studio.jpg) · [Outlined](evidence/folio/widget-preset-audit/sim-groups-outlined.jpg) · [Tonal](evidence/folio/widget-preset-audit/sim-groups-tonal.jpg). The two new presets were checked on the simulator's Surfaces tab and in the full render matrix.

[Explicit card role, radius and override checks](../../../packages/material_theme/test/card_face_presets_test.dart) · [Rendered action and expanded-search checks](../../../packages/material_theme/test/control_role_presets_test.dart)

### Folio follow-up — 7 December 2026

Layered outline assigns a perimeter to task cards and open menu panels. At that stage the period trigger and stage filters were chips, the gallery tab track uses a filled selection indicator, and the floating Folio dock is app-owned. The closed trigger is a poor proxy for the menu panel. The independent component selectors remain available. [Layering guidance](https://www.carbondesignsystem.com/building-blocks/foundations/color/guidelines) · [Radix Card variants](https://www.radix-ui.com/themes/docs/components/card)

Work used a 20 dp page gutter plus 16 dp of Flutter child padding on every task face. The Flat treatment now aligns task text and progress with the page at both ends and uses 8 dp vertical padding. Inset card styles keep their 16 dp. People, Activity and the profile experience row also resolve their page record spacing against the visible card face. Search options and sheet rows keep their own insets. This is layout owned by Folio. Flutter's CardThemeData supplies margin and shape while the child owns its padding. [Flutter card theme](https://api.flutter.dev/flutter/material/CardThemeData-class.html)

The iPhone 18 Pro simulator measured the first task's tappable record at 362 × 145 dp in both appearances, previously 362 × 161 dp. [Work alignment before and after](evidence/folio/work-preset-spacing/flat-alignment.jpg) · [Open period menu in both appearances](evidence/folio/work-preset-spacing/layered-menu.jpg). Seventeen Folio and component-style tests passed on Flutter 3.50.1, including start/end geometry across four presets in both appearances.

Folio now exposes the active tab name in the app bar. The Work period selector uses the Material select-only dropdown, follows the field and menu styles and preserves its selection when leaving Work. The app-bar title opens the presets and component styles. [Current app-bar comparison](evidence/folio/title-menu/headers.jpg) · [Current open period menu](evidence/folio/title-menu/period.png).
