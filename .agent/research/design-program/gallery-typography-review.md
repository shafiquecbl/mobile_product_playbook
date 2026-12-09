# Material gallery typography review

7 December 2026 · The owner approved 14 sp for all six chip families, segmented controls, menu commands and Material editing actions after the filter and control comparisons. The local package now supplies those defaults. The observations below record the pre-change review.

[Current and proposed controls on iPhone, light](evidence/material-theme-review/control-typography-light.jpg) · [Dark](evidence/material-theme-review/control-typography-dark.jpg)

## Evidence and decisions

Scrolled each of the 134 constructor specimens or comparison entries on the current grouped page at a 390 × 844 logical viewport in both appearances. Collected resolved font sizes from laid-out RichText descendants, excluding constructor headings and icon glyphs. Visible strings and measured sizes matched between appearances. For overlays the closed trigger only measures the trigger. The rows below also draw on the existing gallery captures of open menus, messages, dialogs, pickers and toolbars. This pass did not test every overlay at large text sizes.

| Review group | Decision and evidence |
| --- | --- |
| Text field, card and feedback dialogs | Keep the 14 sp field hint and 16 sp card title. Hints, primary content and actions have distinct roles. |
| Material buttons | Keep the 16 sp Save action across filled, outlined, text and elevated buttons. Preview **14 sp on SegmentedButton**. Day/Week are peer options and currently read larger than the 14 sp primary tabs. |
| Chips | **14 sp approved for ChoiceChip and FilterChip filters.** Compare the tag, input token, action and raw chip before applying a shared chip label. Check longer action names at the smaller size. |
| Sliders | Keep the value indicator. The held range tooltip contains short values and units and sits above the thumb. |
| Progress indicators | Keep. Progress geometry has no intrinsic caption; the example owns the percentage alongside it. |
| Dividers | Keep. Library/Saved text adjacent to the vertical divider belongs to its parent. |
| Search | Keep the 16 sp search prompt and query. Results must stay readable as selectable content. |
| Tabs | Keep both tab labels at 14 sp. Selected state already has a sliding pill. |
| List rows and expansion | Keep 16 sp for row titles and 14 sp for supporting text. This gives the collapsed summary a clear leading line. |
| Badges and avatars | Keep badge numerals at 11 sp and avatar initials at 16 sp. A smaller count would be harder to read. |
| MaterialBanner | Keep the 14 sp message and distinct action. Allow wrapping in multi-line messages. |
| Other feedback messages | Keep tooltip and snackbar copy at 14 sp. The action on the snackbar remains prominent. |
| Carousels | Keep content-owned labels. The sample cards use 14 sp; CarouselView provides no independent label. |
| Reorderable lists | Keep 16 sp titles; the draggable row uses the same title role as the ordinary list. |
| Form fields | Keep the field hierarchy. The notebook-name prompt uses 14 sp and helper/error copy uses its own smaller role. |
| Autocomplete | Keep suggestion text at its reading size. The result is a value the user will enter. |
| Material dialogs | Keep title, body and action roles. The modal samples already distinguish a reading task from dismissal or confirmation. |
| Ink feedback | Keep. The ink surface does not own a font; the sample reports a tap count at 14 sp. |
| Grid tiles | Keep the 14 sp photo caption. Image contrast matters more here than a smaller label. |
| Scrolling | Keep. The refreshable feed uses 16 sp row content and the scrollbar has no text role. |
| Selection toolbars | **Compare 16 and 14 sp for compact editing commands.** The gallery renders Uppercase/Lowercase at 16 alongside 14 sp selected text. Compare the mobile toolbar first; desktop and spelling actions also need checking before a shared change. |
| Magnifiers | Keep. The lens magnifies the source text; the specimen instruction is 14 sp. |
| Button layout and surfaces | Keep Cancel/Apply at 16 sp. ButtonBar and merged surfaces inherit their children's type. |
| Dropdown fields and items | Keep the 16 sp selected name in the field. Inspect field-label consistency separately: the FormField and DropdownMenu samples render the Sort by label at different sizes in their initial states. |
| Popup menu entries | Follow-up in Folio confirmed that the open weekly selector still used 16 sp. Its shared popup theme now uses the compact 14 sp label; the regression check measures both entries inside the actual open route. |
| Menu bars and anchors | **Compare 16 and 14 sp on commands and nested menu labels.** Duplicate, Open actions and Organize use 16. Their compact command role is the candidate for change. |
| Navigation glyphs | Keep. Back, close and drawer glyphs have no font-size decision. |
| Animated icons | Keep. The menu morph and expansion glyph use icon geometry. |
| Text selection | Keep the 14 sp reading text in SelectionArea; resizing contextual commands need not change selected text. |
| App information | Keep the About row title at 16 sp and preserve hierarchy in the information dialog and license view. |
| Inline dates | Keep 12 sp weekday initials, 14 sp days and 16 sp year choices. The month grid remains easy to scan. |
| Steppers | Keep 16 sp step titles and 14 sp supporting copy. The current step, controls and following steps remain distinguishable. |
| Data tables | Keep 12 sp headings and 14 sp data. The notebook name and numeric count use the same data size. |
| Top app bars | Keep the 22 sp Library title and the existing expanded/collapsed title hierarchy. |
| Navigation drawers | Keep 14 sp destinations alongside the 16 sp account name and 14 sp address. |
| Navigation rail | Keep 12 sp destination labels. The nearby 14 sp Library text in the compact example is body content. |
| Bottom navigation | Keep the 12 sp destination labels, including fixed and shifting variants. |
| Bottom sheets | Keep reading text and action roles. Review the sheet contents rather than its opening button. |
| Date and time pickers | Keep the visual hierarchy between selected date/time, calendar cells and confirmation. Header and dial values need more emphasis than ordinary control labels. |

[Menu examples](evidence/material-theme-review/menu-entries-anchors-open.png) · [Open pickers and sheet](evidence/material-theme-review/sheets-pickers-open.png) · [Feedback positions](evidence/material-theme-review/feedback-positions.png) · [Open dialogs](evidence/material-theme-review/material-dialogs-flutter.png) · [Editing toolbars](evidence/material-theme-review/editing-menu-radius.png).
