import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'catalogue_page.dart';
import 'component_theme_comparison.dart';
import 'feedback_preview.dart';
import 'material_control_samples.dart';
import 'button_family_samples.dart';
import 'review_section.dart';
import 'progress_samples.dart';
import 'tab_samples.dart';
import 'specimen.dart';
import 'catalog/divider_samples.dart';
import 'catalog/inline_dates_review.dart';
import 'catalog/study_app_info.dart';
import 'catalog/material_navigation.dart' show materialDialogSamples;
import 'catalog/search_samples.dart';
import 'catalog/selection_toolbar_preview.dart';
import 'catalog/batch_samples.dart';
import 'widget_sample.dart';
import 'catalog/slider_samples.dart';

class CompositionReviewPage extends StatefulWidget {
  const CompositionReviewPage({super.key, required this.onThemeChanged});
  final ValueChanged<Brightness> onThemeChanged;

  @override
  State<CompositionReviewPage> createState() => _CompositionReviewPageState();
}

class _CompositionReviewPageState extends State<CompositionReviewPage> {
  static const originalTitle = 'Algebra essentials';
  final name = TextEditingController(text: originalTitle);

  final nameFocus = FocusNode();
  final fieldKey = GlobalKey();

  void editName() {
    nameFocus.requestFocus();
    Scrollable.ensureVisible(
      fieldKey.currentContext!,
      alignment: .25,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 250),
    );
  }

  // Each row names the SDK widgets exercised by a single catalogue example.
  static const reviewBatch = {
    'Tabs': [
      ['TabBar', 'Tab', 'TabBarView', 'TabPageSelector', 'TabPageSelectorIndicator'],
    ],
    'Autocomplete': [
      ['Autocomplete'],
    ],
    'Steppers': [
      ['Stepper'],
    ],
    'Navigation drawers': [
      ['NavigationDrawer', 'NavigationDrawerDestination', 'UserAccountsDrawerHeader'],
    ],
    'Navigation rail': [
      ['NavigationRail'],
    ],
    'Inline dates': [
      ['CalendarDatePicker'],
      ['YearPicker'],
      ['InputDatePickerFormField'],
    ],
    'Date and time pickers': [
      ['DatePickerDialog', 'DateRangePickerDialog', 'TimePickerDialog'],
    ],
    'App information': [
      ['AboutListTile', 'LicensePage'],
    ],
    'List rows and expansion': [
      ['ListTile'],
      ['ExpansionTile'],
      ['ExpansionPanelList'],
    ],
    'Badges and avatars': [
      ['Badge'],
      ['CircleAvatar'],
    ],
    'Feedback messages': [
      ['Tooltip'],
      ['SnackBar', 'SnackBarAction'],
      ['MaterialBanner'],
    ],
    'Selection toolbars': [
      ['AdaptiveTextSelectionToolbar'],
      ['TextSelectionToolbar'],
      ['DesktopTextSelectionToolbar'],
      ['SpellCheckSuggestionsToolbar'],
    ],
    'Magnifiers': [
      ['Magnifier'],
      ['TextMagnifier'],
    ],
    'Button layout and surfaces': [
      ['ButtonBar'],
      ['MergeableMaterial'],
    ],
    'Dropdown fields and items': [
      ['DropdownMenu'],
      ['DropdownMenuFormField'],
      ['DropdownMenuItem'],
    ],
    'Popup menu entries': [
      ['CheckedPopupMenuItem', 'PopupMenuDivider', 'PopupMenuItem'],
    ],
    'Menu bars and anchors': [
      ['MenuBar', 'MenuAnchor', 'MenuAcceleratorLabel'],
    ],
    'Navigation glyphs': [
      ['BackButtonIcon', 'CloseButtonIcon', 'DrawerButtonIcon', 'EndDrawerButtonIcon'],
    ],
    'Animated icons': [
      ['AnimatedIcon'],
      ['ExpandIcon'],
    ],
    'Text selection': [
      ['SelectableText'],
      ['SelectionArea'],
    ],
    'Material dialogs': [
      ['Dialog', 'AlertDialog', 'SimpleDialog', 'SimpleDialogOption', 'AboutDialog'],
    ],
    'Ink feedback': [
      ['InkWell', 'Ink', 'Material'],
      ['InkResponse'],
      ['TableRowInkWell'],
    ],
    'Grid tiles': [
      ['GridTile', 'GridTileBar'],
    ],
    'Scrolling': [
      ['RefreshIndicator', 'Scrollbar'],
    ],
    'Form fields': [
      ['TextFormField'],
      ['InputDecorator'],
    ],
    'Data tables': [
      ['DataTable'],
      ['PaginatedDataTable'],
    ],
    'Carousels': [
      ['CarouselView'],
    ],
    'Reorderable lists': [
      ['ReorderableListView'],
    ],
    'Top app bars': [
      ['AppBar', 'Scaffold', 'Drawer', 'DrawerHeader'],
      ['SliverAppBar', 'FlexibleSpaceBar'],
    ],
    'Bottom navigation': [
      ['NavigationBar', 'NavigationDestination', 'NavigationIndicator'],
      ['BottomNavigationBar'],
      ['BottomAppBar'],
    ],
    'Bottom sheets': [
      ['BottomSheet'],
    ],
  };
  static final batchTypes = {
    for (final rows in reviewBatch.values)
      for (final row in rows) ...row,
  };
  static final batchExamples = {
    for (final item in specimens)
      if (item.sdkLibrary == SdkLibrary.material && batchTypes.contains(item.name))
        item.name: item.build,
  };

  final anchors = {
    for (final name in [
      'Theme overrides',
      ...reviewBatch.keys,
      'Search',
      'Dividers',
      'Progress indicators',
      'Sliders',
      'Pills',
      'Chips',
      'Action buttons',
      'Icon buttons',
      ...ButtonFamilySamples.groups,
      'Other controls',
    ])
      name: GlobalKey(),
  };
  void jumpTo(String name) {
    FocusManager.instance.primaryFocus?.unfocus();
    Scrollable.ensureVisible(
      anchors[name]!.currentContext!,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  // Material primitives with a working example on the review page.
  static const displayed = {
    ...ButtonFamilySamples.types,
    'ElevatedButton',
    'FilledButton',
    'OutlinedButton',
    'TextButton',
    'IconButton',
    'Slider',
    'RangeSlider',
    'SearchBar',
    'SearchAnchor',
    'Divider',
    'VerticalDivider',
    'LinearProgressIndicator',
    'CircularProgressIndicator',
    'RefreshProgressIndicator',
    'ChoiceChip',
    'Chip',
    'InputChip',
    'ActionChip',
    'FilterChip',
    'RawChip',
    'Checkbox',
    'CheckboxListTile',
    'Switch',
    'SwitchListTile',
    'TextField',
    'Card',
    'Dialog',
  };
  static final materialCount = specimens.where((item) => item.sdkLibrary == SdkLibrary.material).map((item) => item.name).toSet().length;
  static final remaining = specimens
      .where(
        (item) =>
            item.sdkLibrary == SdkLibrary.material &&
            !displayed.contains(item.name) &&
            !batchTypes.contains(item.name),
      )
      .toList();

  @override
  void dispose() {
    nameFocus.dispose();
    name.dispose();
    super.dispose();
  }

  Future<void> preview(FeedbackKind kind) async {
    FocusManager.instance.primaryFocus?.unfocus();
    switch (kind) {
      case FeedbackKind.information:
        await showFeedbackPreview(
          context,
          kind: kind,
          title: 'About this set',
          message: 'A collection of 12 algebra flashcards. Edit the name to see it change on the card.',
          actionLabel: 'Got it',
        );
      case FeedbackKind.warning:
        final reset = await showFeedbackPreview(
          context,
          kind: kind,
          title: 'Reset the set name?',
          message:
              'Your edited title will be replaced with “Algebra essentials”.',
          actionLabel: 'Reset name',
          cancelLabel: 'Keep editing',
        );
        if (reset && mounted) name.text = originalTitle;
      case FeedbackKind.error:
        await showFeedbackPreview(
          context,
          kind: kind,
          title: 'Couldn’t save changes',
          message: 'Your draft is still here. You can return to editing without losing your changes.',
          actionLabel: 'Back to editing',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    return Scaffold(
      drawer: const Drawer(
        child: SafeArea(
          child: ListTile(
            title: Text('Navigation drawer'),
            trailing: CloseButton(),
          ),
        ),
      ),
      endDrawer: const Drawer(
        child: SafeArea(
          child: ListTile(title: Text('End drawer'), trailing: CloseButton()),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('Compositions', style: text.headlineLarge),
                      ),
                      PopupMenuButton<String>(
                        tooltip: 'Jump to group',
                        style: AppMaterialTheme.cardIconButtonStyle(context),
                        icon: const Icon(Icons.list_rounded),
                        onSelected: (group) {
                          if (group == 'Folio CRM') {
                            Navigator.pushNamed(context, '/folio');
                          } else if (group == 'Motion gallery') {
                            Navigator.pushNamed(context, '/motion');
                          } else if (group == 'Press feedback') {
                            Navigator.pushNamed(context, '/press');
                          } else if (group == 'Radius preview') {
                            Navigator.pushNamed(context, '/radius');
                          } else {
                            jumpTo(group);
                          }
                        },
                        itemBuilder: (_) => [
                          for (final name in [
                            'Folio CRM',
                            'Motion gallery',
                            'Press feedback',
                            'Theme overrides',
                            'Radius preview',
                            ...anchors.keys.where((key) => key != 'Theme overrides'),
                          ])
                            PopupMenuItem(
                              height: popupItemHeight(context),
                              value: name,
                              child: Text(name),
                            ),
                        ],
                      ),
                      IconButton.filled(
                        style: AppMaterialTheme.cardIconButtonStyle(context),
                        tooltip: theme.brightness == Brightness.light
                            ? 'Switch to dark mode'
                            : 'Switch to light mode',
                        onPressed: () =>
                            widget.onThemeChanged(theme.brightness),
                        icon: Icon(
                          theme.brightness == Brightness.light
                              ? Icons.dark_mode_outlined
                              : Icons.light_mode_outlined,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Material theme · Light and dark approved',
                          style: text.labelLarge?.copyWith(
                            color: colors.secondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        for (final group in reviewBatch.entries)
                          ReviewSection(
                            group.key,
                            key: anchors[group.key],
                            switch (group.key) {
                              'Tabs' => const TabSamples(),
                              'Selection toolbars' => Column(children: [
                                for (final names in group.value)
                                  WidgetSample(names.single, selectionToolbarPreview(names.single)),
                              ]),
                              'Navigation glyphs' => navigationGlyphs(context),
                              'Inline dates' => const InlineDatesReview(),
                              'App information' => WidgetSample('ListTile · AlertDialog', studyAppInfo(context)),
                              'Material dialogs' => WidgetSample('Dialog · AlertDialog · SimpleDialog · SimpleDialogOption', materialDialogSamples(context, aboutBuilder: studyAboutDialog)),
                              'Badges and avatars' => badgeExamples(context),
                              _ => Column(children: [
                                for (final names in group.value)
                                  WidgetSample(names.join(' · '), batchExamples[names.first]!(context)),
                              ]),
                            },
                          ),
                        ReviewSection(
                          'Search',
                          key: anchors['Search'],
                          Column(
                            children: [
                              const WidgetSample(
                                'SearchBar',
                                InlineLessonSearch(),
                              ),
                              WidgetSample(
                                'SearchAnchor.bar',
                                lessonSearchAnchor(context),
                              ),
                            ],
                          ),
                        ),
                        ReviewSection(
                          'Dividers',
                          key: anchors['Dividers'],
                          Column(
                            children: [
                              horizontalDividers(context),
                              const SizedBox(height: 8),
                              verticalDivider(context),
                            ],
                          ),
                        ),
                        ReviewSection(
                          'Progress indicators',
                          key: anchors['Progress indicators'],
                          const ProgressSamples(),
                        ),
                        ReviewSection(
                          'Sliders',
                          key: anchors['Sliders'],
                          Column(
                            children: [
                              volumeSlider(),
                              steppedSlider(),
                              sessionRangeSlider(),
                              disabledSlider(context),
                            ],
                          ),
                        ),
                        MaterialControlSamples(
                          anchors: anchors,
                          showInfo: () => preview(FeedbackKind.information),
                          resetName: () => preview(FeedbackKind.warning),
                          editName: editName,
                        ),
                        const Divider(),
                        const SizedBox(height: 18),
                        Text(
                          'Approved · 3 groups',
                          style: text.labelLarge?.copyWith(
                            color: colors.secondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ReviewSection(
                          'TextField',
                          TextField(
                            key: fieldKey,
                            focusNode: nameFocus,
                            controller: name,
                            textInputAction: TextInputAction.done,
                            maxLines: 1,
                            decoration: const InputDecoration(
                              hintText: 'Name your study set',
                              prefixIcon: Center(
                                widthFactor: 1,
                                child: Icon(Icons.edit_outlined, size: 19),
                              ),
                            ),
                            onTapOutside: (_) =>
                                FocusManager.instance.primaryFocus?.unfocus(),
                          ),
                        ),
                        ReviewSection(
                          'Card',
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/study_format_flashcards.webp',
                                    width: 64,
                                    height: 64,
                                    excludeFromSemantics: true,
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ValueListenableBuilder<
                                          TextEditingValue
                                        >(
                                          valueListenable: name,
                                          builder: (_, value, _) => Text(
                                            value.text.trim().isEmpty
                                                ? 'Untitled set'
                                                : value.text.trim(),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: text.titleLarge,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '12 flashcards',
                                          style: text.bodyMedium?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        ReviewSection(
                          'Dialog',
                          Card(
                            child: Column(
                              children: [
                                for (final kind in FeedbackKind.values) ...[
                                  if (kind != FeedbackKind.values.first)
                                    const Divider(indent: 70, endIndent: 16),
                                  ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 4,
                                    ),
                                    leading: CircleAvatar(
                                      radius: 19,
                                      backgroundColor: kind.background(theme),
                                      child: Icon(
                                        kind.icon,
                                        size: 20,
                                        color: kind.foreground(theme),
                                      ),
                                    ),
                                    title: Text(switch (kind) {
                                      FeedbackKind.information => 'Information',
                                      FeedbackKind.warning => 'Warning',
                                      FeedbackKind.error => 'Error',
                                    }, style: text.titleMedium),
                                    subtitle: Text(
                                      'Dialog · ${kind.name}',
                                      style: text.bodySmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_forward,
                                      size: 18,
                                      color: colors.onSurfaceVariant,
                                    ),
                                    onTap: () => preview(kind),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        ReviewSection(
                          'Theme overrides',
                          const ComponentThemeComparison(),
                          key: anchors['Theme overrides'],
                        ),
                        const Divider(),
                        const SizedBox(height: 18),
                        if (remaining.isEmpty)
                          Text('$materialCount/$materialCount on the review page', style: text.labelLarge)
                        else ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          title: const Text('Still to review'),
                          subtitle: Text(
                            '${materialCount - remaining.length}/$materialCount on the review page · ${remaining.length} still to add',
                          ),
                          children: [
                            for (final family
                                in remaining
                                    .map((item) => item.family)
                                    .toSet()
                                    .toList()
                                  ..sort())
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(family),
                                subtitle: Text(
                                  remaining
                                      .where((item) => item.family == family)
                                      .map((item) => item.name)
                                      .join(', '),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => CataloguePage(
                                onThemeChanged: widget.onThemeChanged,
                              ),
                            ),
                          ),
                          child: const Text('Browse Material widgets'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
