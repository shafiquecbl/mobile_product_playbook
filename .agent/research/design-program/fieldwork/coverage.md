# Fieldwork coverage

Source audit on 5 December 2026 against the 39 approved review groups and 131 distinct Material catalogue types. A type appears once, under its principal use, including controls shared across two review groups. Named constructors count toward their declaring type. The approved checklist and widget register supply the denominators. [Gallery checklist][checklist] · [SDK register][register]

| Evidence class | Distinct types | Meaning |
|---|---:|---|
| Direct | 51 | Fieldwork or one of its three linked field tools constructs the widget, instantiates an app subclass or calls its dedicated modal helper. Includes the manual’s own About action. |
| Composed | 32 | A named task control uses the type through a motion-package implementation, framework child or inherited menu behavior. Mode, orientation and platform can determine which branch appears. |
| Reference | 48 | The integrated manual offers an explicit specimen. This audit found no separate use of the type on the specified task paths. |
| **Total** | **131** | **39 approval groups** |

The reference column is the full list of reference-only types for this audit. Choose **Field manual → Material widget index** and search the exact class name to open its specimen. **Theme review** opens the grouped direct widget examples. **Gallery options → Approved compositions** opens the original 39-group review used for this audit. Four whole checklist groups have only reference coverage (SDK carousels, button layout and surfaces, animated icons, and navigation drawers). Explore uses the package carousel. [Manual routes][shell] · [Catalogue][catalogue] · [Review][review]

A route test opened both additions from Fieldwork home. After saving Headland loop, **My trip → Plan a weekend** opened the stepper. **Journal → Trail briefing → Field handbook** opened the searchable, pinnable guides. [Trip entry][trip] · [Journal entry][journal]

## Approved Material groups

| Group | Direct | Composed | Reference | Task and source |
|---|---|---|---|---|
| Text field, card and feedback dialogs | `TextField` `Card` | — | — | Journal note entry and cards. Discard confirmation uses the dialog group below. [Studio][studio] · [Journal][journal] |
| Material buttons | `FilledButton` `TextButton` `IconButton` `OutlinedButton` `CloseButton` `SegmentedButton` `PopupMenuButton` | `BackButton` `TextSelectionToolbarTextButton` `DesktopTextSelectionToolbarButton` | `ElevatedButton` `FloatingActionButton` `ToggleButtons` `DropdownButton` `DropdownButtonFormField` `CheckboxMenuButton` `RadioMenuButton` `SubmenuButton` `DrawerButton` `EndDrawerButton` `RawMaterialButton` `MaterialButton` | Journal tabs and save, Studio close, landmark buttons and handbook sort. App bars supply back. Selection actions vary by platform. [Journal][journal] · [Studio][studio] · [Landmarks][media] · [Handbook][handbook] |
| Chips | `ChoiceChip` `FilterChip` | `RawChip` | `Chip` `InputChip` `ActionChip` | Select a terrain, observation category or gear. Both chip variants compose RawChip. [Explore][explore] · [Desk][desk] |
| Sliders | `Slider` | — | `RangeSlider` | Set observation confidence or break duration. [Studio][studio] · [Desk][desk] |
| Progress indicators | `LinearProgressIndicator` | `CircularProgressIndicator` | `RefreshProgressIndicator` | File selection and briefing progress. The pack’s action control shows a spinner while saving. [Pack][pack] · [Journal][journal] · [Action feedback][feedback] |
| Dividers | `Divider` | `VerticalDivider` | — | Schedule sections and observation review. The date picker uses a vertical divider in its landscape layout. [Desk][desk] · [My trip][trip] |
| Search | `SearchBar` `SearchAnchor` | — | — | Filter the stage table or search guide titles, regions and text in a full-screen search view. [Desk][desk] · [Handbook][handbook] |
| Tabs | `TabBar` `Tab` `TabBarView` | — | `TabPageSelector` `TabPageSelectorIndicator` | Browse all or pinned guides by tapping or swiping. [Handbook][handbook] |
| List rows and expansion | `ListTile` `CheckboxListTile` `SwitchListTile` `RadioListTile` | `Checkbox` `Switch` `Radio` | `ExpansionTile` `ExpansionPanelList` | Select pack files, pace and breaks. The three labeled tile controls compose their native inputs. Journal details use SoftReveal. [Pack][pack] · [Desk][desk] · [Journal][journal] |
| Badges and avatars | `Badge` `CircleAvatar` | — | — | Saved walk count on My trip. Circle marks the selected studio site. [Shell][shell] · [Studio][studio] |
| Material banner | `MaterialBanner` | — | — | Adding a field guide note to the journal displays a dismissible confirmation. [Handbook][handbook] |
| Other feedback messages | `Tooltip` `SnackBar` `SnackBarAction` | — | — | Explain drag affordance and undo a removed walk. [My trip][trip] |
| Carousels | — | — | `CarouselView` | Explore uses SoftCarousel for looping, controls and indicators. [Explore][explore] |
| Reorderable lists | — | `ReorderableListView` | — | Reorder saved walks. SoftAnimatedList selects its reorderable implementation when a callback is supplied. [My trip][trip] · [List implementation][animatedlist] |
| Form fields | `TextFormField` | `InputDecorator` | — | Validate an observation. The Material text field builds its decoration. [Studio][studio] |
| Autocomplete | `Autocomplete` | — | — | Enter an optional tag and select a matching suggestion. [Studio][studio] |
| Material dialogs | `AlertDialog` | `Dialog` `AboutDialog` | `SimpleDialog` `SimpleDialogOption` | Confirm discard or apply a walking schedule. About Fieldwork opens the framework AboutDialog via AboutListTile. [Studio][studio] · [Desk][desk] · [Shell][shell] |
| Ink feedback | `Material` `Ink` `InkWell` | `InkResponse` | `TableRowInkWell` | Tap a photo site. Calendar days use InkResponse. Trail stage rows have no selection handler. [Studio][studio] · [My trip][trip] · [Desk][desk] |
| Grid tiles | `GridTile` | — | `GridTileBar` | Choose a photo site. Its caption is a padded ColoredBox. [Studio][studio] |
| Scrolling | — | `Scrollbar` | `RefreshIndicator` | Platform scroll behavior and the license reader can supply a scrollbar. Walking notes separately use scroll-linked progress. [Shell][shell] · [Walking notes][scroll] |
| Selection toolbars | — | `AdaptiveTextSelectionToolbar` `TextSelectionToolbar` `DesktopTextSelectionToolbar` | `SpellCheckSuggestionsToolbar` | Default journal editing menus depend on selection and platform. The field supplies no spell-check configuration. [Journal][journal] |
| Magnifiers | — | `TextMagnifier` `Magnifier` | — | A supported mobile selection gesture can request the Material text lens. The landmark map has its own camera zoom. [Studio][studio] · [Landmarks][media] |
| Button layout and surfaces | — | — | `ButtonBar` `MergeableMaterial` | Available in the review and widget index. [Review][review] |
| Dropdown fields and items | `DropdownMenu` | — | `DropdownMenuFormField` `DropdownMenuItem` | Select a trail briefing. The desk fixes its page size, so its table does not request the rows-per-page dropdown. [Journal][journal] · [Desk][desk] |
| Popup menu entries | `CheckedPopupMenuItem` | `PopupMenuItem` | `PopupMenuDivider` | Sort guides using InsetCheckedPopupMenuItem, an app subclass of CheckedPopupMenuItem. PopupMenuItem supplies its base behavior. Those two type entries describe one control. [Handbook][handbook] · [Menu row][menurow] |
| Menu bars and anchors | — | `MenuAnchor` `MenuItemButton` | `MenuBar` `MenuAcceleratorLabel` | The Material briefing dropdown anchors a menu of tappable items. [Journal][journal] |
| Navigation glyphs | — | `BackButtonIcon` `CloseButtonIcon` | `DrawerButtonIcon` `EndDrawerButtonIcon` | Framework glyphs for route back and Studio close. [Shell][shell] · [Studio][studio] |
| Animated icons | — | — | `AnimatedIcon` `ExpandIcon` | Journal and pack show direction with static icons and motion wrappers. [Journal][journal] · [Pack][pack] |
| Text selection | `SelectableText` | — | `SelectionArea` | Select a saved journal entry. [Journal][journal] |
| App information | `AboutListTile` | `LicensePage` | — | Field manual → About Fieldwork → licenses. [Shell][shell] |
| Inline dates | — | `CalendarDatePicker` `YearPicker` `InputDatePickerFormField` | — | My trip’s modal date picker exposes month, year and text-entry modes. [My trip][trip] |
| Steppers | `Stepper` | — | — | Choose trip dates, enter a meeting point, then review and save the weekend plan. [Weekend plan][weekend] |
| Data tables | `PaginatedDataTable` | `DataTable` | — | Search and page through trail stages. The paginated widget builds the table. [Desk][desk] |
| Top app bars | `AppBar` `Scaffold` | `SliverAppBar` | `Drawer` `DrawerHeader` `FlexibleSpaceBar` | Shell and task routes have top bars. The framework license reader has a sliver app bar in its detail layout. [Shell][shell] |
| Navigation drawers | — | — | `NavigationDrawer` `NavigationDrawerDestination` `UserAccountsDrawerHeader` | The shell uses a bar or rail. [Shell][shell] |
| Navigation rail | `NavigationRail` | — | — | At widths of 760 logical pixels and above, switch between Explore, My trip and Journal on the rail. [Shell][shell] |
| Bottom navigation | `NavigationBar` `NavigationDestination` | `NavigationIndicator` | `BottomNavigationBar` `BottomAppBar` | On narrower screens the destination bar supplies the selected indicator. [Shell][shell] |
| Bottom sheets | `BottomSheet` | — | — | Direct modal-sheet requests open the tool chooser and observation review. [Tools][tools] · [Studio][studio] |
| Date and time pickers | `DatePickerDialog` `DateRangePickerDialog` `TimePickerDialog` | — | — | My trip chooses a day, the weekend plan chooses a date range, and Desk and Studio request times. All call the corresponding modal helpers. [My trip][trip] · [Weekend plan][weekend] · [Desk][desk] · [Studio][studio] |

Composition checks used the Material UI 1.12.0 sources resolved by the gallery. A Flutter test compared the register’s full set of class names with the live catalogue’s Material specimen names and matched all 131. The relevant files under `lib/src/` include `date_picker.dart`, `calendar_date_picker.dart`, `about.dart`, `action_buttons.dart`, `adaptive_text_selection_toolbar.dart`, `magnifier.dart`, `dropdown_menu.dart`, `navigation_bar.dart` and `paginated_data_table.dart`. In particular, the table’s page-size selector requires `onRowsPerPageChanged`, and a tappable table row requires a row action. Fieldwork configures neither. The platform-dependent composition rows describe source paths. The linked test cases cover trip planning, studio saves, stage filtering and handbook search. [Dependency lock][lock] · [Trip test][triptest] · [Studio test][studiotest] · [Desk test][desktest] · [Weekend test][weekendtest] · [Handbook test][handbooktest]

## Reusable motion

The package usage table names 16 interactions. Explore also constructs the carousel’s optional parallax child. It is included on the carousel row. Follow the trace for the indicator to find its internal constructor. [Public API][motionapi] · [Package usage table][motionreadme]

| Interaction | Try it in Fieldwork | Constructor or implementation |
|---|---|---|
| `SoftCarousel` | Explore → swipe across the last walk and return to the first. The photo uses `SoftCarouselParallax` inside the card. | [Explore][explore] |
| `SoftPageIndicator` | Explore → watch the dot position during a partial carousel swipe. | [Explore][explore] → [SoftCarousel calls buildCarouselIndicator][carousel] → [SoftPageIndicator._carousel][indicator] |
| `SoftFavouriteTransfer` | Save a featured walk to the trip destination. | [Explore][explore] |
| `SoftExpandCard` | Tap a smaller trail guide and return to the originating card. | [Explore][explore] |
| `SoftPress` | Activate the save or view-trip action inside trail details. | [Explore][explore] |
| `SoftAnimatedList` | Add, reorder, remove or undo a saved walk. | [My trip][trip] |
| `SoftHoldToRepeat` | Hold either party-size control. | [My trip][trip] |
| `SoftHoldToConfirm` | Choose a day and hold to confirm the itinerary. | [My trip][trip] |
| `SoftDragPanel` | Open the offline pack and drag its contents panel. | [Pack][pack] |
| `SoftShimmerHint` | Show or hide file sizes using the directional hint. | [Pack][pack] |
| `SoftAnimatedValue` | Change the file selection and watch the preparation gauge. | [Pack][pack] |
| `SoftActionFeedback` | Save the selected pack and observe its working and ready states. | [Pack][pack] |
| `SoftSwipePanels` | Switch between journal notes and the trail briefing. | [Journal][journal] |
| `SoftAsyncContent` | Request a trail briefing and watch the loading-to-content transition. | [Journal][journal] |
| `SoftStreamingText` | Read, stop or replay the local briefing. | [Journal][journal] |
| `SoftReveal` | Open and close the route details below a briefing. | [Journal][journal] |

[checklist]: ../../../../examples/flutter_widget_gallery/README.md
[register]: ../widget-coverage.tsv
[catalogue]: ../../../../examples/flutter_widget_gallery/lib/catalogue_page.dart
[review]: ../../../../examples/flutter_widget_gallery/lib/composition_review_page.dart
[shell]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/fieldwork_home.dart
[tools]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/field_tools.dart
[media]: ../../../../examples/flutter_widget_gallery/lib/motion/media_demo.dart
[scroll]: ../../../../examples/flutter_widget_gallery/lib/motion/scroll_demo.dart
[lock]: ../../../../examples/flutter_widget_gallery/pubspec.lock
[triptest]: ../../../../examples/flutter_widget_gallery/test/fieldwork_test.dart
[studiotest]: ../../../../examples/flutter_widget_gallery/test/observation_studio_test.dart
[desktest]: ../../../../examples/flutter_widget_gallery/test/trail_desk_test.dart
[motionapi]: ../../../../packages/material_theme/lib/motion.dart
[motionreadme]: ../../../../packages/material_theme/README.md
[carousel]: ../../../../packages/material_theme/lib/src/motion/soft_carousel.dart
[indicator]: ../../../../packages/material_theme/lib/src/motion/soft_page_indicator.dart
[feedback]: ../../../../packages/material_theme/lib/src/motion/soft_action_feedback.dart
[animatedlist]: ../../../../packages/material_theme/lib/src/motion/soft_animated_list.dart
[trip]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/trip.dart
[explore]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/explore.dart
[pack]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/pack.dart
[studio]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/observation_studio.dart
[journal]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/journal.dart
[desk]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/trail_desk.dart
[weekend]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/weekend_plan.dart
[handbook]: ../../../../examples/flutter_widget_gallery/lib/fieldwork/handbook.dart
[menurow]: ../../../../examples/flutter_widget_gallery/lib/menu_option_face.dart
[weekendtest]: ../../../../examples/flutter_widget_gallery/test/weekend_plan_test.dart
[handbooktest]: ../../../../examples/flutter_widget_gallery/test/field_handbook_test.dart
