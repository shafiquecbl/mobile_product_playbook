# Folio surface directions

Reference study · 7 December 2026. These are working descriptions for visual review. The reference authors have not named presets for our package.

| Reference | Visible treatment | Transfer to Folio |
| --- | --- | --- |
| [Original CRM · Ronas IT](https://dribbble.com/shots/26011763-CRM-Mobile-App-Design) | White page, fine outlines around task and experience cards, grey idle filters, dark active filter, dark primary action. The semicircular chart sits on the page. | Use the task queue to judge outline weight. Keep the chart outside a card. |
| [Second CRM · Ronas IT](https://dribbble.com/shots/25898757-CRM-Mobile-App-UI-Design) | The task screen shares the original CRM treatment. Statistics uses cream and blush filled metric cards plus one dark feature card. | Outline repeated records. Use tonal fills selectively for summaries and retain labels on status chips. |
| [Property Booking · Azmir Sheikh](https://dribbble.com/shots/26528293-Property-Booking-App-Payment-Flow-UI) | Pale page, white grouped forms, fine borders on individual fields and payment choices, black primary action. Serif headings and sans-serif form text change its character. | Study the fields and type pairing separately. Choosing outlined fields does not require outlining every content card. |
| [Shipping & Delivery · SM Rubel](https://dribbble.com/shots/27811701-Shipping-Delivery-App-UI-Modern-Logistics-Mobile-App-Design) | Grey page, white summary and form cards, pale filled fields inside the cards, black navigation, warm highlights on progress and actions. Tracking uses a white sheet over a map. | A close relative of the current preset. Nested filled fields can pick up the page tone inside a white card. |

## Presets worth comparing

Use the existing Folio Work screen with identical tasks, chart, typography, spacing, corner radii and accent. Compare three treatments side by side.

- **Soft Surface** — pale grey page and white cards. Surface contrast groups each task.
- **Tonal** — white page and pale grey cards. A lightly tinted card is a further colour choice. This reverses the light surface order and is independent of dark mode.
- **Outlined** — white page and matching task cards with a fine stroke. Inactive filter chips retain a neutral fill. A selected filter has a distinct fill and legible label. Menus and dialogs need a readable edge over both page and card.

A fourth experiment for a dense queue is a shared surface with row dividers and section headings. This requires list composition in addition to theme values. Keep it separate from the first comparison.

## Independent references

- [IBM Carbon colour](https://carbondesignsystem.com/elements/color/overview/) documents white and grey themes and alternation between surface layers.
- [Material cards](https://developer.android.com/develop/ui/compose/components/card) illustrates filled, outlined and elevated treatments for a component.
- [GOV.UK summary list](https://design-system.service.gov.uk/components/summary-list/) illustrates grouping with horizontal rules and an optional containing card.

## Outlined family audit · 7 December 2026

Scope: code and reference review. Only Work and its task sheet have simulator evidence from the initial trial. Decisions below are proposals for the rest of the gallery.

| Family | Proposed treatment | Review surface |
| --- | --- | --- |
| Cards, expansion, grid and dashboard | One subtle stroke on each independent record. A dashboard summary may use a semantic tint. Keep charts on the page when the chart belongs to the page. | Two adjacent tasks, an expanded task, a card with a child tile |
| Lists and tables | For one collection, draw one outer boundary and dividers between records as needed. Standalone tiles may own a boundary. Selected rows use a fill and selection indicator. | People directory, assignees, selected table row |
| Text, search and selection fields | Stroke the editable control. Show a more prominent focus edge and labelled errors. A compact search or filter trigger may stay tonal. On expanded search, frame only the editable area. | Empty, focused, filled, error and disabled fields |
| Buttons, chips and tabs | Primary action stays filled. Use a surface-coloured face and outline for an explicit secondary outlined button. Idle filters use #F4F4F4 in light mode, active filters retain their accent and check. In grouped tabs, use one track and one selected indicator. | Work filters, This week, Move to review confirmation |
| Checkbox, radio and switch | Distinguish the empty control with an identifiable edge or track; show checked state through mark, dot or thumb position plus fill. Each list row follows its host collection. | Mixed selected and unselected rows with keyboard focus |
| Popup, dropdown, autocomplete and submenu | Give the open panel one subtle edge where it meets content. Keep the inset selected row filled. Submenus own their new panel edge. | Open each menu over both a white card and the page |
| Dialogs, sheets and pickers | A scrim separates the modal surface. Keep the interior quiet; outline independent form fields and choices. Use filled dates and a continuous tonal band for ranges. | Confirmation, date-range picker, assignee sheet |
| App bars, dock, rails and drawers | Use a single edge at the content boundary where overlap needs separation. Keep individual destinations quiet and mark the selected one. Folio's dock is app-owned. | Scroll under the dock, switch tabs, open drawer |
| Banner, snackbar, tooltip and badges | Inline banner can use a subtle edge or semantic fill and an icon. Floating snackbar and tooltip can use a solid contrasting surface. Status text and icon communicate meaning. | Warning, error, and transient messages |
| Sliders, progress and charts | Preserve active and inactive tracks and readable values. Focus belongs to the adjustable control. | Range endpoints, determinate progress and the Work gauge |

Current implementation routes: card, list tile, expansion tile, data table, popup menu and snackbar share the card shape. Input decoration has a preset branch. Dropdown menu style sets its panel side to none. Search bar draws a focus edge. Dialog and sheet have independent shapes. The shared card shape therefore both omits some surfaces and can add an unintended border elsewhere. Package wrappers and app-owned compositions require rendered checks alongside native ThemeData. Verify default and custom radius in both brightness modes.

Reference reasoning: the CRM task view uses outlined records and tonal filters; its statistics view uses filled summaries. Carbon separates subtle row dividers, selected fills and focus borders. The shadcn examples show separate treatments for field triggers, panels, primary and secondary actions. Atlassian distinguishes overlay surfaces from ordinary grouping. For an essential boundary or state cue, check 3:1 against adjacent colours under WCAG 2.2 SC 1.4.11; decorative card boundaries can be subtler. The neutral chip fill alone is not a selection cue.

Sources: [Ronas CRM](https://dribbble.com/shots/25898757-CRM-Mobile-App-UI-Design), [Carbon structured lists](https://carbondesignsystem.com/components/structured-list/style/), [Carbon input states](https://carbondesignsystem.com/components/text-input/style/), [shadcn select](https://raw.githubusercontent.com/shadcn-ui/ui/main/apps/v4/registry/new-york-v4/ui/select.tsx), [shadcn dialog](https://raw.githubusercontent.com/shadcn-ui/ui/main/apps/v4/registry/new-york-v4/ui/dialog.tsx), [shadcn buttons](https://raw.githubusercontent.com/shadcn-ui/ui/main/apps/v4/registry/new-york-v4/ui/button.tsx), [Atlassian elevation](https://atlassian.design/foundations/elevation/), [W3C non-text contrast](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html).

### Approved control variants

For the broader question-led study and preset selection method, see [How to build a theme from component decisions](theme-combinations.md).

The Folio preset pairs outlined surfaces with tonal controls. In the CRM reference, quiet filled filters and a solid selected filter share a screen with outlined task records. Outlined badges and buttons in shadcn are per-component variants. Its line tabs use an active indicator. These are independent choices from the border on the surrounding card. Keep neutral icon actions filled, present the menu panel with one perimeter and retain the filled selection pill inside. An all-outlined control collection would be an optional variant for a future review.

Sources: [Ronas CRM](https://dribbble.com/shots/25898757-CRM-Mobile-App-UI-Design), [shadcn button variants](https://ui.shadcn.com/docs/components/button), [badge variants](https://ui.shadcn.com/docs/components/badge), [tab variants](https://ui.shadcn.com/docs/components/tabs), [dropdown menu source](https://github.com/shadcn-ui/ui/blob/main/apps/v4/registry/new-york-v4/ui/dropdown-menu.tsx).


### Folio component viewer · 2026-12-07

The package enum describes surfaces. The viewer calls its preset **Outlined surfaces** to reflect its outlined records and fields with soft controls. A component can also offer a separate outline treatment. Flutter documents elevated, filled and outlined cards. Radix Themes documents outline and soft variants for icon buttons. These are independent component choices. [Flutter Card](https://api.flutter.dev/flutter/material/Card-class.html) · [Radix Icon Button](https://www.radix-ui.com/themes/docs/components/icon-button)

In Folio the five experimental selectors apply to cards, controls, fields, tabs and menu panels. An explicit choice stays in effect across appearance and preset switches. A per-group Preset choice restores inheritance. The selectors are local to the Folio viewer. [Simulator comparison](evidence/folio/component-styles/comparison.jpg)
