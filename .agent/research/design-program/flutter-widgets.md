# Flutter visual widget catalogue

**3 December 2026.** The standalone [Flutter gallery](../../../examples/flutter_widget_gallery/README.md) exposes 198 searchable component names. The Dart analyzer resolved 577 public widget classes across all 13 framework entry libraries at Flutter 3.50.1, revision `ae9b586f34a8443573f82ef57c3bf914a908cbf7`. The [widget-by-widget TSV](widget-coverage.tsv) contains a disposition, a reason, a gallery lookup name where applicable, exporting libraries and source path for each class. [Reproduce the audit](sdk-audit/README.md)

## What should get a preview?

| Entry type | Inclusion decision | Example preview |
| --- | --- | --- |
| Visible component | Include a public mobile widget or a named constructor with recognisable visible output that the designer can choose or style. | Show an elevated, filled and outlined card with identical content. |
| Behaviour with a visible result | Include a short interactive scene when the effect only makes sense with content or an action. | Scroll a title into its compact, pinned state. Drag a sheet halfway and release. |
| Composition or infrastructure | Record the reason and link a scene that uses it where instructive. | A row can use `Flexible` to wrap a long title. The preview belongs to the row, which has the visible result. A controller has no standalone swatch. |
| System-owned surface | Label its owner, entry point and platform. Use real-device evidence where the native UI is relevant. | A gallery button can launch the system photo picker. Capture the transition rather than promising a Flutter theme for the picker. |

## Component and interaction families

The table presents examples and suggested design comparisons. The TSV identifies exactly which names are selectable in the Flutter app. Motion exercises belong to the separate interaction study. [Material components](https://docs.flutter.dev/ui/widgets/material) · [Cupertino widgets](https://docs.flutter.dev/ui/widgets/cupertino) · [Base widget categories](https://docs.flutter.dev/ui/widgets)

| Family | Material and Cupertino examples | Base widgets or useful comparison |
| --- | --- | --- |
| Actions and press feedback | `FilledButton`, `ElevatedButton`, `TextButton`, `OutlinedButton`, `IconButton`, `FloatingActionButton`, `CupertinoButton` | Compare icon and label alignment, the visible shape, hit target and press feedback. |
| Single and multiple selection | `Checkbox`, `Radio`, `Switch`, `SegmentedButton`, `ChoiceChip`, `FilterChip`, `CupertinoCheckbox`, `CupertinoRadio`, `CupertinoSwitch`, `CupertinoSlidingSegmentedControl` | Show one or many selected, the change between values and disabled labels. `RadioGroup` is part of the radio example. |
| Values, date and time | `Slider`, `RangeSlider`, `CalendarDatePicker`, `TimePickerDialog`, `CupertinoSlider`, `CupertinoPicker`, `CupertinoDatePicker`, `CupertinoTimerPicker` | Exercise a range, value label, picker wheel and cancellation. |
| Text entry, search and suggestions | `TextField`, `TextFormField`, `SearchBar`, `SearchAnchor`, `Autocomplete`, `CupertinoTextField`, `CupertinoSearchTextField` | `EditableText` underlies custom input. Compare keyboard-open, selection handles, clear button, error, multiline and long content. |
| Typography, imagery and graphics | `CircleAvatar`, `Badge`, `Chip` | `Text`, `RichText`, `Icon`, `Image`, `FadeInImage`, `DecoratedBox`, `CustomPaint`. Use a shared specimen with wrapping, an icon, an image and a failed-image example. |
| Surfaces, grouping and settings rows | `Card`, `ListTile`, `CheckboxListTile`, `SwitchListTile`, `ExpansionTile`, `Divider`, `CupertinoListSection`, `CupertinoListTile` | Compare surface fill, edge, nesting, leading and trailing alignment, keyboard focus and clipped touch feedback. |
| Navigation and app frame | `AppBar`, `NavigationBar`, `NavigationRail`, `NavigationDrawer`, `TabBar`, `CupertinoNavigationBar`, `CupertinoTabBar` | Use working destinations. Check selected labels, the back gesture and returning to a scrolled tab. |
| Menus and contextual actions | `MenuAnchor`, `MenuItemButton`, `PopupMenuButton`, `DropdownMenu`, `Tooltip`, `CupertinoContextMenu` | Open at a screen edge, inspect the anchor, select and dismiss. Check focus restoration. |
| Dialogs, sheets and temporary feedback | `AlertDialog`, `BottomSheet`, `SnackBar`, `MaterialBanner`, `CupertinoAlertDialog`, `CupertinoActionSheet` | `DraggableScrollableSheet`. Show entry, partial drag, keyboard, cancel and return to the initiating control. |
| Progress, refresh and status | `LinearProgressIndicator`, `CircularProgressIndicator`, `RefreshIndicator`, `CupertinoActivityIndicator`, `CupertinoSliverRefreshControl` | Compare known progress, indeterminate activity, completion and reduced motion. |
| Scrolling, collections and data | `SliverAppBar`, `Scrollbar`, `CarouselView`, `ReorderableListView`, `DataTable`, `PaginatedDataTable`, `CupertinoSliverNavigationBar`, `CupertinoScrollbar` | `ListView`, `GridView`, `PageView`, `SliverList`, `SliverGrid`, `SliverResizingHeader`. Show mixed content, collapsing headers and a short list for comparison. |
| Motion, gestures and visual effects | `Dismissible` with a swipe action, `Hero` with two routes, `AnimatedSwitcher` with two states | Compare `AnimatedSize`, `AnimatedAlign`, `AnimatedOpacity`, `FadeTransition`, `SlideTransition`, `BackdropFilter` and `ClipRRect` in small scenes. Include gesture interruption and reduced motion. |

## What the theme can control

- Start with semantic colour roles and type, then use the public component theme supported by that widget. A global card shape reaches all three Material 3 card variants. Give the switchable gallery theme a visible selected, error and disabled state where meaningful. [ThemeData](https://api.flutter.dev/flutter/material/ThemeData-class.html) · [Card variants and the shared card theme](https://api.flutter.dev/flutter/material/Card-class.html) · [WidgetStateProperty](https://api.flutter.dev/flutter/widgets/WidgetStateProperty-class.html)
- Material and Cupertino resolve appearance differently. Check the properties each control consumes. Bridge shared roles such as accent and type into the Cupertino theme. Use explicit settings or a reusable component when shape, spacing or behaviour requires them. [CupertinoThemeData](https://api.flutter.dev/flutter/cupertino/CupertinoThemeData-class.html)
- Use a `ThemeExtension` for product tokens that Flutter does not model, and define interpolation for values intended to animate during a theme change. A widget must read the token to use it. Capture both ends and the transition when previewing the result. [ThemeExtension](https://api.flutter.dev/flutter/material/ThemeExtension-class.html)
- A sliver is a scroll-layout primitive. Try a collapsing title when reading or browsing benefits from more space. Compare the expanded, midway and collapsed states plus scrolling back. Record whether reading position and context survive the transition. [Flutter slivers](https://docs.flutter.dev/ui/layout/scrolling/slivers)

## Coverage and review

| Public widget disposition | Classes | Where to inspect |
|---|---:|---|
| Gallery | 198 | Search by SDK name. 131 Material, 49 Cupertino and 18 base widgets. Related subcomponents can open a shared working scene. |
| Infrastructure | 170 | App hosting, theme inheritance, builders, focus, selection and state coordination. |
| Layout | 73 | Includes `Flexible`, `Padding` and `SliverList`. Their effect appears through supplied content. |
| Behavior | 56 | Includes `AnimatedSwitcher`, `Hero` and `Dismissible`. Examine movement or gestures as interactions. |
| Painting | 26 | Decorators, filters and effects that modify supplied pixels or geometry. |
| System | 11 | Embedding or operating-system-owned surfaces. |
| Developer | 9 | Debug, inspection and instrumentation UI. |
| Type | 34 | 33 abstract types and one privately constructed type. |
| **Total** | **577** | All exported class names have a recorded disposition. |

`Text`, `Image`, `Banner` and `Icon` render visible content. `EditableText` accepts editing, `RawScrollbar` draws a scroll thumb, and `RawMagnifier` draws a lens. All three have gallery entries despite their lower-level APIs. `Focus`, `RawMenuAnchor` and `RadioGroup` coordinate child behavior and their output depends on a supplied child. `CheckedModeBanner` serves developer diagnostics. `PlatformViewSurface` embeds content owned by another renderer. The widget's responsibility determines its disposition.

The class inventory counts named constructors under their owning class. The published tests mount every gallery entry at phone width and exercise selected interactions, including switch state, search and six editing actions. Physical platforms, variants and assistive settings can be reviewed separately for a component chosen for production. [Gallery tests](../../../examples/flutter_widget_gallery/test) · [Official widget index](https://docs.flutter.dev/reference/widgets)

## Transfer a selected visual finish to the gallery

Worked handoff, 3 December 2026. The Home Match failure exposed a difference between *choosing a widget by name* and *choosing the user's action*. A filter suggestion can be selected and removed. An extracted value in a read-only review is just content, even if both look like chips. Apply the following comparison to the chosen product before writing a reusable theme package. The current gallery demonstrates SDK widgets. This handoff is a proposed Flutter trial.

| Decision | Starting point in Flutter | Acceptance in a composed screen |
|---|---|---|
| Several preferences can coexist | Use the multi-select behavior of FilterChip. Inspect the resolved selected and unselected fill, side, checkmark, label, padding and focus in ChipThemeData. Use ChoiceChip for a mutually exclusive set, with selection owned by the screen. | Turn two independent preferences on, remove one and keep the other. Compare optical size and spacing with the benchmark while retaining distinct accessible targets. Test a long label and the last item after wrapping. [FilterChip](https://api.flutter.dev/flutter/material/FilterChip-class.html) · [ChipThemeData](https://api.flutter.dev/flutter/material/ChipThemeData-class.html) |
| A draft remains editable amid surrounding controls | A multiline TextField supplies editing and selection. The input decoration theme owns the family of fill, label and focus edges. Screen layout owns available height, action placement and scrolling. | Enter six lines, focus the last line, reopen after editing a different preference, then increase text scale. The keyboard leaves both the cursor and a route to the primary action reachable. [Input decoration theme](https://api.flutter.dev/flutter/material/InputDecorationThemeData-class.html) |
| A photograph establishes place | Reserve the image slot in layout and choose the crop at target width. The image provider resolves independently of the route. Keep labels on an appropriate surface if the image is missing. | Check cache hit, delayed load and error using the same underlying draft. A late image must not shift the control under a finger. [Flutter image resolution](https://api.flutter.dev/flutter/painting/ImageProvider/resolve.html) |
| The same family appears on another task | Reuse surface, action, label and selected roles. Make the outer canvas/background change independently from control shape. | Compare an editor and a confirmation flow at equal phone scale with a populated state, focus, long content and failure. Record where a component theme is sufficient and where a composed control owns behavior. Choose the package API after this evidence. |

The [browser comparison](home-match-trial/compare.html) provides a visual target for the first task. Success in a browser does not establish native Flutter text editing, assistive output or performance. Keep the product decision open until the owner approves the visual family.
