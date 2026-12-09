# Flutter widget gallery

Theme review shows Material widgets on one continuous page. Tap a group tab to jump to its heading, or scroll the page and watch the active tab follow. The constructor name appears above each example. The main specimens use the public Soft UI Material import and inherit the app theme. The import supplies finishes that the native subthemes cannot express. Its Autocomplete comparison opens the same field under both imports. Use the appearance button to compare the same controls and state in light and dark.

**Gallery options → Approved compositions** opens the earlier design review, including the custom menu rows, dialog actions and toolbar finishes. Inside that page, use **Jump to group → Theme overrides** to compare the package, Flutter default and custom Card.

Use **Gallery options → Radius preview** to compare Original, 8 dp, 4 dp and Square on the same controls. Change the appearance in the app bar and expand Theme settings to try a brand, compact spacing, the system font and press feedback. Return to the catalogue to inspect other widgets with the same settings. [Light comparison](../../.agent/research/design-program/evidence/material-theme-review/radius-comparison-light.png) · [Dark comparison](../../.agent/research/design-program/evidence/material-theme-review/radius-comparison-dark.png).

[Compare all six presets across nine groups and their open states](../../.agent/research/design-program/evidence/folio/widget-preset-audit/index.html).

## Folio CRM

Open **Gallery options → Folio CRM** to see the current gallery preset on real screens. Run `flutter run -t lib/folio.dart` to start directly in Folio with Studio selected. Tap the **app-bar title ⌄** to switch between Soft Surface, Studio, Outlined, Tonal, Flat and Layered outline in place, or choose **Widget gallery** to inspect the same preset by component. The palette action changes presets in the gallery. The sun/moon action changes brightness.

**App-bar title ⌄ → Component styles** opens five independent selectors. Try tonal Cards, outlined Controls, outlined Fields, underlined Tabs and outlined Menus. Inspect the app-bar icons and filter chips on Work, the input on People and the open **This week** panel. Tabs changes the selected destination in the floating dock. The weekly period is a single-select dropdown. Controls styles the task filter chips. Studio pairs outlined records with soft filters. Outlined also outlines neutral icon actions, chips and the search field. Both keep the primary action filled and the selected dock destination distinct. Each selector can follow the preset again. **Reset styles** restores all five. Experiments stay in Folio for the current session across preset and appearance changes. The main widget gallery shows the underlying package preset.

Work shows the weekly activity dial and tasks by status. Tap **This week** to inspect the menu over the page, or open a task to see its owners and the move confirmation. People opens the searchable studio directory and profiles. Activity shows task updates. The demo uses local fixtures and bundled portraits.

### Grouped gallery typography review

**Approved and applied in the local package** · All six chip families, segmented controls, menu commands and Material editing actions use 14 sp. Primary buttons and selected dropdown field values use 16 sp. Folio inherits its filter styling directly from the package.

Open **Gallery options → Control typography** for Selection, Menus, Editing and Chips. The previous row recreates the 16 sp baseline. The approved row uses the active package theme. Switch appearance in the app bar. The synced filter comparison remains under **Selection → Compare 16 and 14 sp**.

[Typography audit and recommendations for all 39 groups](../../.agent/research/design-program/gallery-typography-review.md).

## Motion previews

Open **Flutter Way studies** at `/#/motion/flutter-way` for the eight original studies and the combined package preview. Start in Carousel workshop, compare a normal photo swipe with parallax, then switch to Postcard deck and swipe across the last item. The [source index and review guide](../../.agent/research/design-program/motion/flutter-way-study.md#gallery-review) lists the original videos and what to try in each demo.

Open **Offline trail pack** at `/#/motion/flutter-way/trail-pack` to try the three latest public motion widgets together. Drag Pack contents upwards, tap Show file sizes and change a file selection. Enable Fail next save, save the pack, then retry. The gallery simulates the save locally.

Open `/#/motion` for the interaction gallery. The reading plan at `/#/motion/reusable` combines the first five approved interactions. Open **Reading library** at `/#/motion/library` to review the next three together.

- Save the suggested article, drag its handle to reorder it, then remove it and tap Undo.
- Open Refresh options, choose Simulate failed refresh, and tap Retry. The current suggestion stays available throughout.
- Tap a saved article to start its summary. Stop it mid-sentence, or select another article as words arrive. The previews use local fixtures.

Open **Trail planner** at `/#/motion/trail-planner` to try the third batch. Save the trail to the heart in the app bar, tap or hold the group controls, then hold to confirm the walk. Release early to cancel.

## Visual review checklist

All 39 review groups are approved in light and dark as of 4 December 2026. [Final eight groups in light and dark](../../.agent/research/design-program/evidence/material-theme-review/pending-eight-light-dark.png). The review page covers all 131 distinct Material widget types in the catalogue. Multiple constructors of one type count once.

- [x] Text field, card and feedback dialogs
- [x] Material buttons (23 types)
- [x] Chips (6 types) — Chip, ChoiceChip, FilterChip, InputChip, ActionChip and RawChip
- [x] Sliders — continuous, stepped and disabled Slider, plus a two-handle RangeSlider. Track alignment and the value popup on hold are approved.
- [x] Progress indicators — LinearProgressIndicator, CircularProgressIndicator and RefreshProgressIndicator. Flutter finishing approved in light and dark.
- [x] Dividers — full-width Divider, a Divider aligned with list text, and a VerticalDivider between metrics. Approved in light and dark.
- [x] Search — SearchBar filters lessons on the page. SearchAnchor.bar opens the approved full-screen design with suggested lessons, a result count, highlighted matches, and clear and empty states. Approved in light and dark.
- [x] Tabs — [Sliding pill design approved](../../.agent/research/design-program/evidence/material-theme-review/tabs-concept.png). Flutter finishing approved. Compare TabBar and TabBar.secondary, tap or swipe the TabBarView and watch the TabPageSelector indicators. [Light and dark preview](../../.agent/research/design-program/evidence/material-theme-review/tabs-themed.png).
- [x] List rows and expansion — ListTile, ExpansionTile and ExpansionPanelList.
- [x] Badges and avatars — Badge dot, Badge.count and CircleAvatar use native sizing and geometry with themed foreground and fill colors.
- [x] MaterialBanner — approved in light and dark, including the side margins, rounded corners and balanced Dismiss action inset. [Banner preview](../../.agent/research/design-program/evidence/material-theme-review/banner-insets.png).
- [x] Other feedback messages — Tooltip and SnackBar with SnackBarAction.

- [x] Carousels — CarouselView inherits the shared card fill, radius and flat elevation. Swipe to review snapping. Each app supplies its own item content.
- [x] Reorderable lists — interaction example. Drag a themed ListTile by its handle. During the drag it uses the flat card surface.
- [x] Form fields — enter a short collection title to see validation, then correct it. Compare the read-only InputDecorator surface.
- [x] Autocomplete — type part of a book title and select a suggestion. The overlay uses the shared popup surface and inset menu rows. Arrow keys move the highlight and Enter selects.
- [x] Material dialog design approved and implemented. The reading dialog has one primary action. The session alert, feedback confirmation and app information give both actions equal width and height. The neutral tonal and lime treatments preserve their roles. The shelf chooser retains the selected shelf when reopened. [Light and dark Flutter dialogs](../../.agent/research/design-program/evidence/material-theme-review/material-dialogs-flutter.png).
- [x] Ink feedback — Flutter finishing approved. Tap the lesson, bookmark or selectable table row.
- [x] Grid tiles — Flutter finishing approved. Each bundled landscape has its own bookmark.
- [x] Scrolling — Flutter finishing approved. Pull to refresh or drag the Material scrollbar. [All three groups in light and dark](../../.agent/research/design-program/evidence/material-theme-review/ink-grid-scrolling-flutter.png).
- [x] Selection toolbars — finishing approved, including the desktop and spelling menu corners. Compare adaptive (Material phone), mobile, desktop and spelling menus. Use each open toolbar to change its sample text. The editor and the review share the card surface and theme typography. The desktop and spelling panels read PopupMenuThemeData.shape and clip the action surface to the shared card radius. [Updated corners in light and dark](../../.agent/research/design-program/evidence/material-theme-review/editing-menu-radius.png).
- [x] Magnifiers — drag the tinted standalone lens or hold a word and drag the selection handle in the themed editable field. Flutter draws the native TextMagnifier lens internally.
- [x] Button layout and surfaces — add or reset items in ButtonBar and join or separate the sections in MergeableMaterial. [Final eight in light and dark](../../.agent/research/design-program/evidence/material-theme-review/final-eight-flutter.png).
- [x] Dropdown fields and items — compare the approved field surface and inset selection across DropdownMenu, DropdownMenuFormField and the native DropdownMenuItem selector.
- [x] Popup menu entries — check the trailing selection mark and toggle Show notes in CheckedPopupMenuItem or choose Restore defaults below PopupMenuDivider.
- [x] Menu bars and anchors — compare the shared card-colored triggers and selected rows, change sorting from MenuBar or MenuAnchor, then restore it with the MenuAcceleratorLabel action. [Light and dark Flutter review](../../.agent/research/design-program/evidence/material-theme-review/menu-entries-anchors-flutter.png) · [Open menu states](../../.agent/research/design-program/evidence/material-theme-review/menu-entries-anchors-open.png).
- [x] Navigation glyphs — compare BackButtonIcon, CloseButtonIcon, DrawerButtonIcon and EndDrawerButtonIcon.
- [x] Animated icons — tap AnimatedIcon to morph the menu glyph and ExpandIcon to reveal or hide the reading details.
- [x] Text selection — compare one SelectableText with SelectionArea across two Text widgets. [Light and dark Flutter review](../../.agent/research/design-program/evidence/material-theme-review/glyphs-motion-selection-flutter.png).
- [x] App information — [approved design](../../.agent/research/design-program/evidence/material-theme-review/app-information-concept.png) implemented with ListTile and AlertDialog. The package list and license text come from Flutter’s LicenseRegistry. The SDK catalogue retains AboutListTile and LicensePage. [Current dialog](../../.agent/research/design-program/evidence/material-theme-review/material-dialogs-flutter.png) and [license flow](../../.agent/research/design-program/evidence/material-theme-review/app-information-flutter.png).
- [x] Inline dates — [approved design](../../.agent/research/design-program/evidence/material-theme-review/inline-dates-gallery-concept.png) implemented with CalendarDatePicker, YearPicker and InputDatePickerFormField sharing one date. The month label and trailing action align with the date field edges. [Flutter light/dark review](../../.agent/research/design-program/evidence/material-theme-review/inline-dates-flutter.png).
- [x] Steppers — [approved light and dark design](../../.agent/research/design-program/evidence/material-theme-review/stepper-concept.png). Flutter opens at Review details. The connector and upcoming marker use softer theme outlines. Tap a step or use Back and Continue. Completed steps show a check. [Flutter Stepper in light and dark](../../.agent/research/design-program/evidence/material-theme-review/stepper-flutter.png).
- [x] Data tables — Flutter finishing approved, including the icon buttons and pagination alignment. [approved inventory design](../../.agent/research/design-program/evidence/material-theme-review/data-tables-inventory-concept.png). The [Flutter preview in both appearances](../../.agent/research/design-program/evidence/material-theme-review/inventory-tables-flutter.png) shows the stock summary and a selected edition. Sort by a column heading, filter by status, select rows across pages, and use **Rows** in the title area to change the page size. The stock totals are derived from the same 24 sample editions.

- [x] Top app bars — [design approved](../../.agent/research/design-program/evidence/material-theme-review/top-app-bars-concept.png). The [Flutter samples in light and dark](../../.agent/research/design-program/evidence/material-theme-review/top-app-bars-flutter.png) are approved with the page background and card-colored icon buttons. Open the shelves and reading preferences from either bar. Scroll inside Reading list to see the [title move into the pinned toolbar](../../.agent/research/design-program/evidence/material-theme-review/reading-list-scroll.webp).
- [x] Navigation drawers — [concept approved](../../.agent/research/design-program/evidence/material-theme-review/drawer-rail-concept.png). Open the menu, choose Library or Saved and reopen to check the selection.
- [x] Navigation rail — concept approved. Switch between Library and Saved and review the icon indicator above the label. [Flutter drawer and rail in light and dark](../../.agent/research/design-program/evidence/material-theme-review/drawer-rail-flutter.png).

- [x] Bottom navigation — compare NavigationBar, BottomNavigationBar and BottomAppBar with Library and Saved destinations. [Selected design](../../.agent/research/design-program/evidence/material-theme-review/bottom-navigation-sheet-concept.png).
- [x] Bottom sheets — open the modal BottomSheet, choose its reading-list action or dismiss it. [Flutter navigation and open sheet in light and dark](../../.agent/research/design-program/evidence/material-theme-review/bottom-navigation-sheet-flutter.png).
- [x] Date and time pickers — open the date, date-range and time dialogs. [Picker design approved](../../.agent/research/design-program/evidence/material-theme-review/pickers-tonal-preview.png). [Themed Flutter dialogs in light and dark](../../.agent/research/design-program/evidence/material-theme-review/pickers-flutter.png) are approved. [iPhone before and after](../../.agent/research/design-program/evidence/material-theme-review/iphone-picker-spacing.png) shows the tighter date and time dialogs and edge-to-edge range calendar. The range calendar uses its native Save text action. [Light and dark review](../../.agent/research/design-program/evidence/material-theme-review/navigation-sheets-pickers.png) · [Open sheet and dialogs](../../.agent/research/design-program/evidence/material-theme-review/sheets-pickers-open.png).

[Approved design](../../.agent/research/design-program/evidence/material-theme-review/list-feedback-concept.png) · [Flutter finishing in light and dark](../../.agent/research/design-program/evidence/material-theme-review/list-feedback-themed.png). Both expansion samples start open. Tap the bookmark for its tooltip. Use **Show message** for the floating bottom snackbar and **Show banner** for the top banner with 16 dp side margins and rounded corners. Both use ScaffoldMessenger and can be dismissed independently. [Overlay positions in light and dark](../../.agent/research/design-program/evidence/material-theme-review/feedback-positions.png).

To compare the secondary actions, tap the outlined **Reset name** button in **Action buttons** to open the warning dialog. Phone previews · [Light outline](../../.agent/research/design-program/evidence/material-theme-review/outlined-light.png) · [Dark outline](../../.agent/research/design-program/evidence/material-theme-review/outlined-dark.png) · [Light dialog](../../.agent/research/design-program/evidence/material-theme-review/warning-light.png) · [Dark dialog](../../.agent/research/design-program/evidence/material-theme-review/warning-dark.png).

Use **Menus and dropdowns** to compare the two field constructors. The selected menu item carries a check. [Light appearance](../../.agent/research/design-program/evidence/material-theme-review/native-dropdown-light.png) · [Dark appearance](../../.agent/research/design-program/evidence/material-theme-review/native-dropdown-dark.png). Under **Selection buttons**, compare the card-colored segmented and toggle groups in [light](../../.agent/research/design-program/evidence/material-theme-review/native-selection-light.png) and [dark](../../.agent/research/design-program/evidence/material-theme-review/native-selection-dark.png) appearances.

Use **Submenu** to compare the inset selected row with the dropdown. Under **Text editing buttons**, Cut, Copy, Paste and Change case share the selected text. **Legacy buttons** follows directly below. [Light and dark comparison](../../.agent/research/design-program/evidence/material-theme-review/submenu-editing-legacy.png)

## Run locally

Run these commands from this directory with FVM installed.

```sh
fvm install
fvm flutter pub get
fvm flutter run -d chrome
```

For a native run, use `fvm flutter devices` and replace `chrome` with the selected simulator or device ID. The SDK-provided Material and Cupertino imports are intentional for the audited revision. Resolving them against this project’s FVM pin keeps the class inventory reproducible.

## Coverage

The full SDK audit tracks every exported Widget subclass, including layout helpers, infrastructure and development tools. The current catalogue exposes the Material entries classified as visually reviewable. Named constructors may share one specimen. The audit records the entry or classification for every class. [Class inventory](../../.agent/research/design-program/widget-coverage.tsv)

To verify the gallery from this directory:

```sh
fvm flutter analyze --no-pub
fvm flutter test --no-pub
```

The tests exercise search, navigation, one interactive selection and reset, editing menus and phone-width mounting. For an updated SDK, review the public class inventory, add the relevant live examples and run the checks again.

At a 320 logical pixel viewport with text scaled to 160%, the gallery’s dropdown and menu button samples can overflow. The app information dialog is verified separately at that size.
