import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../feedback_preview.dart';
import '../dialog_action_pair.dart';
import '../radio_menu_sample.dart';
import '../menu_option_face.dart';
import '../autocomplete_menu.dart';

import '../specimen.dart';
import '../sample_value.dart';
import 'search_samples.dart';
import 'tab_bar_sample.dart';
import 'magnifier_sample.dart';
import 'material_editing_toolbar.dart';

const _places = ['Library', 'Saved'];
const _icons = [Icons.menu_book_outlined, Icons.bookmark_outline];
const _activeIcons = [Icons.menu_book, Icons.bookmark];
const _books = ['Form and Field', 'Printed Matter', 'Colour Studies'];
const _readingList = [
  ..._books,
  'Paper and Ink',
  'Ways of Seeing',
  'The Working Studio',
  'Collected Prints',
  'Drawing Lines',
];
final _startDate = DateTime(2026);
final _endDate = DateTime(2030, 12, 31);

List<Specimen> _scene(
  String family,
  List<String> names,
  WidgetBuilder build,
) => [
  for (final name in names) Specimen(name, SdkLibrary.material, family, build),
];

Widget _accountHeader(BuildContext context) {
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  return UserAccountsDrawerHeader(
    decoration: BoxDecoration(color: colors.surfaceContainerLow),
    currentAccountPictureSize: const Size.square(48),
    currentAccountPicture: CircleAvatar(
      backgroundColor: colors.secondaryContainer,
      foregroundColor: colors.onSecondaryContainer,
      child: const Text('SR'),
    ),
    accountName: Text('Sam Reed', style: theme.textTheme.titleMedium),
    accountEmail: Text(
      'sam@example.com',
      style: theme.textTheme.bodyMedium?.copyWith(
        color: colors.onSurfaceVariant,
      ),
    ),
  );
}

Widget _shelves(BuildContext context, int index) {
  final theme = Theme.of(context);
  return ListView(
    primary: false,
    padding: const EdgeInsets.all(16),
    children: [
      Text(_places[index], style: theme.textTheme.titleLarge),
      const SizedBox(height: 12),
      for (var i = 0; i < (index == 1 ? 2 : _books.length); i++)
        _bookRow(context, i),
    ],
  );
}

Widget _bookRow(BuildContext context, int i) {
  final theme = Theme.of(context);
  final palette = theme.extension<BadgePalette>();
  final coverColors = [
    palette?.teal ?? theme.colorScheme.secondaryContainer,
    palette?.amber ?? theme.colorScheme.tertiaryContainer,
    palette?.lilac ?? theme.colorScheme.primaryContainer,
  ];
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Container(
          width: 27,
          height: 38,
          decoration: BoxDecoration(
            color: coverColors[i % coverColors.length],
            borderRadius: BorderRadius.circular(3),
            border: BorderDirectional(
              start: BorderSide(
                color: theme.colorScheme.onSurface.withValues(alpha: .18),
                width: 3,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(_readingList[i], style: theme.textTheme.bodyMedium),
        ),
      ],
    ),
  );
}

final List<Specimen> materialNavigation = [
  ..._scene(
    'Navigation',
    ['NavigationBar', 'NavigationDestination', 'NavigationIndicator'],
    (context) => _selection(
      (index, select) => NavigationBar(
        selectedIndex: index,
        onDestinationSelected: select,
        destinations: [
          for (var i = 0; i < _places.length; i++)
            NavigationDestination(icon: Icon(_icons[i]), label: _places[i]),
        ],
      ),
    ),
  ),
  ..._scene(
    'Navigation',
    ['BottomNavigationBar'],
    (context) => _selection(
      (index, select) => BottomNavigationBar(
        currentIndex: index,
        onTap: select,
        items: [
          for (var i = 0; i < _places.length; i++)
            BottomNavigationBarItem(
              icon: Icon(_icons[i]),
              activeIcon: Icon(_activeIcons[i]),
              label: _places[i],
            ),
        ],
      ),
    ),
  ),
  ..._scene(
    'Navigation',
    ['NavigationRail'],
    (_) => SampleValue<int>(
      1,
      (context, index, select) => SizedBox(
        height: 256,
        child: Row(
          children: [
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: select,
              destinations: [
                for (var i = 0; i < _places.length; i++)
                  NavigationRailDestination(
                    icon: Icon(_icons[i]),
                    selectedIcon: Icon(_activeIcons[i]),
                    label: Text(_places[i]),
                  ),
              ],
            ),
            Expanded(child: _shelves(context, index)),
          ],
        ),
      ),
    ),
  ),
  ..._scene(
    'Navigation',
    ['NavigationDrawer', 'NavigationDrawerDestination'],
    (_) => SampleValue<int>(
      1,
      (context, index, select) => SizedBox(
        height: 330,
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          child: Scaffold(
            primary: false,
            drawer: Builder(
              builder: (drawerContext) => NavigationDrawer(
                selectedIndex: index,
                onDestinationSelected: (next) {
                  select(next);
                  Scaffold.of(drawerContext).closeDrawer();
                },
                children: [
                  _accountHeader(drawerContext),
                  for (var i = 0; i < _places.length; i++)
                    NavigationDrawerDestination(
                      icon: Icon(_icons[i]),
                      selectedIcon: Icon(_activeIcons[i]),
                      label: Text(_places[i]),
                    ),
                ],
              ),
            ),
            body: Builder(
              builder: (bodyContext) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    tooltip: 'Open library navigation',
                    icon: const Icon(Icons.menu_rounded),
                    onPressed: Scaffold.of(bodyContext).openDrawer,
                  ),
                  Expanded(child: _shelves(bodyContext, index)),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  ),
  ..._scene(
    'Navigation',
    [
      'TabBar',
      'TabBarView',
      'Tab',
      'TabPageSelector',
      'TabPageSelectorIndicator',
    ],
    (context) => DefaultTabController(
      length: 2,
      child: Column(
        children: [
          tabBarSample(context, _places),
          const SizedBox(
            height: 104,
            child: TabBarView(
              children: [
                Center(child: Text('All books')),
                Center(child: Text('Saved books')),
              ],
            ),
          ),
          const TabPageSelector(),
        ],
      ),
    ),
  ),
  ..._scene('Navigation', [
    'Drawer',
    'DrawerHeader',
    'DrawerButton',
    'DrawerButtonIcon',
    'AppBar',
    'Scaffold',
  ], (context) => _librarySample(context, readingList: false)),
  ..._scene(
    'Navigation',
    ['EndDrawerButton', 'EndDrawerButtonIcon'],
    (context) =>
        _librarySample(context, readingList: false, showEndDrawerButton: true),
  ),
  ..._scene('Navigation', ['UserAccountsDrawerHeader'], _accountHeader),
  ..._scene('Navigation', [
    'SliverAppBar',
    'FlexibleSpaceBar',
  ], (context) => _librarySample(context, readingList: true)),
  ..._scene(
    'Navigation',
    ['BackButton', 'BackButtonIcon', 'CloseButton', 'CloseButtonIcon'],
    (context) => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BackButton(onPressed: () => Navigator.maybePop(context)),
        CloseButton(onPressed: () => Navigator.maybePop(context)),
      ],
    ),
  ),
  ..._scene('Navigation', ['BottomAppBar'], (context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return _selection(
      (index, select) => BottomAppBar(
        child: IconButtonTheme(
          data: IconButtonThemeData(
            style: theme.iconButtonTheme.style?.copyWith(
              backgroundColor: WidgetStatePropertyAll(
                colors.secondaryContainer,
              ),
              foregroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? colors.secondary
                    : colors.onSurfaceVariant,
              ),
            ),
          ),
          child: Row(
            spacing: 8,
            children: [
              for (var i = 0; i < _places.length; i++)
                IconButton(
                  tooltip: _places[i],
                  isSelected: i == index,
                  icon: Icon(_icons[i]),
                  selectedIcon: Icon(_activeIcons[i]),
                  onPressed: () => select(i),
                ),
            ],
          ),
        ),
      ),
    );
  }),
  ..._scene('Search', ['SearchBar'], (_) => const InlineLessonSearch()),
  ..._scene('Search', ['SearchAnchor'], lessonSearchAnchor),
  ..._scene(
    'Menus',
    [
      'PopupMenuButton',
      'PopupMenuDivider',
      'PopupMenuItem',
      'CheckedPopupMenuItem',
    ],
    (_) => SampleValue(
      true,
      (context, showNotes, update) => Row(
        children: [
          Expanded(
            child: Text(showNotes ? 'Book notes visible' : 'Book notes hidden'),
          ),
          PopupMenuButton<bool>(
            clipBehavior: ThemeGeometry.of(context).radius == null
                ? Clip.none
                : Clip.antiAlias,
            tooltip: 'Book list options',
            padding: EdgeInsets.zero,
            style: AppMaterialTheme.cardIconButtonStyle(context),
            icon: const Icon(Icons.more_horiz_rounded),
            offset: const Offset(0, 4),
            constraints: const BoxConstraints(minWidth: 192, maxWidth: 280),
            onSelected: (toggle) => update(toggle ? !showNotes : true),
            itemBuilder: (context) => [
              InsetCheckedPopupMenuItem<bool>(
                height: popupItemHeight(context),
                value: true,
                checked: showNotes,
                child: menuOptionFace('Show notes', selected: showNotes),
              ),
              const PopupMenuDivider(),
              InsetPopupMenuItem<bool>(
                height: popupItemHeight(context),
                value: false,
                padding: EdgeInsets.zero,
                child: menuOptionFace('Restore defaults', selected: false),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
  ..._scene('Menus', [
    'MenuAnchor',
    'MenuBar',
    'MenuItemButton',
    'SubmenuButton',
    'MenuAcceleratorLabel',
  ], _menu),
  ..._scene('Menus', [
    'CheckboxMenuButton',
    'RadioMenuButton',
  ], (context) => _menu(context, nativeControls: true)),
  ..._scene('Dialogs', [
    'Dialog',
    'AlertDialog',
    'SimpleDialog',
    'SimpleDialogOption',
    'AboutDialog',
  ], materialDialogSamples),
  ..._scene(
    'Dialogs',
    ['AboutListTile', 'LicensePage'],
    (context) => const AboutListTile(
      applicationName: 'Widget gallery',
      applicationVersion: '1.0',
      child: Text('About and licenses'),
    ),
  ),
  ..._scene(
    'Dialogs',
    ['BottomSheet'],
    (context) => FilledButton.tonal(
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        builder: (c) => SafeArea(
          child: ListTile(
            title: const Text('Move to reading list'),
            trailing: const Icon(Icons.bookmark_add_outlined),
            onTap: () => Navigator.pop(c),
          ),
        ),
      ),
      child: const Text('Open sheet'),
    ),
  ),
  ..._scene(
    'Date and time',
    ['DatePickerDialog', 'DateRangePickerDialog', 'TimePickerDialog'],
    (context) => Wrap(
      spacing: 8,
      children: [
        OutlinedButton(
          onPressed: () => showDatePicker(
            context: context,
            builder: AppMaterialTheme.datePickerBuilder,
            firstDate: _startDate,
            lastDate: _endDate,
            initialDate: DateTime(2026, 4, 15),
          ),
          child: const Text('Date'),
        ),
        OutlinedButton(
          onPressed: () => showDateRangePicker(
            context: context,
            firstDate: _startDate,
            lastDate: _endDate,
            initialDateRange: DateTimeRange(
              start: DateTime(2026, 4, 13),
              end: DateTime(2026, 4, 17),
            ),
          ),
          child: const Text('Date range'),
        ),
        _dialogButton(
          context,
          'Time',
          (c) => const TimePickerDialog(
            initialTime: TimeOfDay(hour: 15, minute: 0),
          ),
        ),
      ],
    ),
  ),
  ..._scene(
    'Date and time',
    ['CalendarDatePicker'],
    (context) => CalendarDatePicker(
      initialDate: _startDate,
      firstDate: _startDate,
      lastDate: _endDate,
      onDateChanged: (_) {},
    ),
  ),
  ..._scene(
    'Date and time',
    ['YearPicker'],
    (context) => _selection(
      (index, select) => SizedBox(
        height: 225,
        child: YearPicker(
          firstDate: _startDate,
          lastDate: _endDate,
          selectedDate: DateTime(_startDate.year + index),
          onChanged: (date) => select(date.year - _startDate.year),
        ),
      ),
    ),
  ),
  ..._scene(
    'Date and time',
    ['InputDatePickerFormField'],
    (context) => InputDatePickerFormField(
      firstDate: _startDate,
      lastDate: _endDate,
      initialDate: _startDate,
    ),
  ),
  ..._scene(
    'Search',
    ['Autocomplete'],
    (context) => Autocomplete<String>(
      optionsViewBuilder: (_, select, options) =>
          AutocompleteMenu(options: options, onSelected: select),
      optionsBuilder: (value) => _books.where(
        (book) => book.toLowerCase().contains(value.text.toLowerCase()),
      ),
      fieldViewBuilder: (c, controller, focus, submit) => TextField(
        controller: controller,
        focusNode: focus,
        decoration: const InputDecoration(labelText: 'Find a book'),
        onSubmitted: (_) => submit(),
      ),
    ),
  ),
  for (final name in [
    'DropdownButton',
    'DropdownButtonFormField',
    'DropdownMenu',
    'DropdownMenuFormField',
    'DropdownMenuItem',
  ])
    Specimen(
      name,
      SdkLibrary.material,
      'Menus',
      (c) => _selection((index, select) {
        final items = [
          for (var i = 0; i < _books.length; i++)
            DropdownMenuItem(
              value: i,
              child: _dropdownOption(_books[i], selected: i == index),
            ),
        ];
        final entries = [
          for (var i = 0; i < _books.length; i++)
            DropdownMenuEntry(
              value: i,
              label: _books[i],
              style: menuEntryStyle(c, i == index),
              trailingIcon: menuCheck(c, i == index),
            ),
        ];
        void changed(int? next) {
          if (next != null) select(next);
        }

        final menu = PopupMenuTheme.of(c);
        final menuShape = menu.shape;
        final menuRadius = switch (menuShape) {
          RoundedSuperellipseBorder(:final borderRadius) ||
          RoundedRectangleBorder(
            :final borderRadius,
          ) => borderRadius.resolve(Directionality.of(c)),
          _ => ThemeGeometry.of(c).borderRadiusOr(AppRadius.r16),
        };
        final arrow = Icon(
          Icons.arrow_drop_down,
          color: Theme.of(c).colorScheme.onSurfaceVariant,
        );
        final field = switch (name) {
          'DropdownMenu' => DropdownMenu<int>(
            expandedInsets: EdgeInsets.zero,
            selectOnly: true,
            trailingIcon: arrow,
            selectedTrailingIcon: const Icon(Icons.arrow_drop_up),
            initialSelection: index,
            dropdownMenuEntries: entries,
            onSelected: changed,
          ),
          'DropdownMenuFormField' => DropdownMenuFormField<int>(
            expandedInsets: EdgeInsets.zero,
            selectOnly: true,
            trailingIcon: arrow,
            selectedTrailingIcon: const Icon(Icons.arrow_drop_up),
            initialSelection: index,
            dropdownMenuEntries: entries,
            onSelected: changed,
          ),
          'DropdownButtonFormField' => DropdownButtonFormField<int>(
            initialValue: index,
            itemHeight: null,
            items: items,
            icon: arrow,
            selectedItemBuilder: (_) => [
              for (final book in _books)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(book),
                ),
            ],
            isExpanded: true,
            borderRadius: menuRadius,
            elevation: menu.elevation?.round() ?? 8,
            dropdownColor: menu.color,
            onChanged: changed,
          ),
          _ => Focus(
            canRequestFocus: false,
            child: Builder(
              builder: (context) => Stack(
                children: [
                  // The decorator sets the field height, including scaled text.
                  // The dropdown owns the entire field's hit area and menu anchor.
                  ExcludeSemantics(
                    child: InputDecorator(
                      isFocused: Focus.of(context).hasFocus,
                      decoration: InputDecoration(
                        suffixIcon: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 12),
                          child: arrow,
                        ),
                        suffixIconConstraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 24,
                        ),
                      ),
                      child: Text(
                        ' ',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: index,
                        items: items,
                        isExpanded: true,
                        itemHeight: null,
                        borderRadius: menuRadius,
                        elevation: menu.elevation?.round() ?? 8,
                        dropdownColor: menu.color,
                        icon: const SizedBox.shrink(),
                        selectedItemBuilder: (_) => [
                          for (final book in _books)
                            Padding(
                              // Aligned SDK dropdowns already inset the label by 16.
                              padding: const EdgeInsetsDirectional.only(
                                start: 8,
                                end: 32,
                              ),
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(book),
                              ),
                            ),
                        ],
                        onChanged: changed,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        };
        if (name == 'DropdownMenu' || name == 'DropdownMenuFormField') {
          return Semantics(label: _books[index], child: field);
        }
        // Legacy routes paint a rectangular focus/hover ink underneath the
        // item. The option paints those states using the menu theme instead.
        return Theme(
          data: Theme.of(c).copyWith(
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            splashFactory: usesInsetMenuInk(c) ? NoSplash.splashFactory : null,
            highlightColor: usesInsetMenuInk(c) ? Colors.transparent : null,
          ),
          child: field,
        );
      }),
    ),
  Specimen('Magnifier', SdkLibrary.material, 'Text editing', magnifierSample),
  for (final name in [
    'AdaptiveTextSelectionToolbar',
    'TextSelectionToolbar',
    'TextSelectionToolbarTextButton',
    'DesktopTextSelectionToolbar',
    'DesktopTextSelectionToolbarButton',
    'SpellCheckSuggestionsToolbar',
    'TextMagnifier',
  ])
    Specimen(
      name,
      SdkLibrary.material,
      'Text editing',
      (c) => TextFormField(
        initialValue: name == 'SpellCheckSuggestionsToolbar'
            ? 'Read the bok'
            : 'Select this passage to edit it.',
        decoration: const InputDecoration(
          helperText: 'Hold a word, then drag a selection handle.',
          helperMaxLines: 2,
        ),
        magnifierConfiguration: TextMagnifierConfiguration(
          magnifierBuilder: (context, controller, info) =>
              TextMagnifier(magnifierInfo: info),
        ),
        contextMenuBuilder: (context, editor) {
          final items = name == 'SpellCheckSuggestionsToolbar'
              ? [
                  ContextMenuButtonItem(
                    label: 'book',
                    onPressed: () {
                      final value = editor.textEditingValue;
                      final range = value.selection;
                      if (range.isValid) {
                        editor.userUpdateTextEditingValue(
                          value.replaced(range, 'book'),
                          SelectionChangedCause.toolbar,
                        );
                      }
                      editor.hideToolbar();
                    },
                  ),
                ]
              : editor.contextMenuButtonItems;
          return materialEditingToolbar(
            context,
            name: name,
            anchors: editor.contextMenuAnchors,
            items: items,
          );
        },
      ),
    ),
];

// The SDK route fixes the side inset at 16 dp and the list ends at 8 dp.
// Keep the 3 dp row breathing room and widen only the painted option.
Widget _dropdownOption(String label, {required bool selected}) {
  const rowInset = 3.0;
  final extraWidth = 2 * (16 - kMaterialListPadding.top - rowInset);
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth + extraWidth;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: rowInset),
        child: OverflowBox(
          fit: OverflowBoxFit.deferToChild,
          minWidth: width,
          maxWidth: width,
          child: menuOptionFace(label, selected: selected, minHeight: 42),
        ),
      );
    },
  );
}

Widget _selection(Widget Function(int, ValueChanged<int>) builder) =>
    SampleValue<int>(0, (_, index, select) => builder(index, select));

Widget _librarySample(
  BuildContext context, {
  required bool readingList,
  bool showEndDrawerButton = false,
}) {
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  final cardAction = AppMaterialTheme.cardIconButtonStyle(context);
  final leading = Center(child: DrawerButton(style: cardAction));
  final actions = [
    if (showEndDrawerButton)
      EndDrawerButton(style: cardAction)
    else
      Builder(
        builder: (context) => IconButton.filled(
          style: cardAction,
          tooltip: 'Reading preferences',
          icon: const Icon(Icons.tune_rounded),
          onPressed: Scaffold.of(context).openEndDrawer,
        ),
      ),
  ];
  return SizedBox(
    height: readingList ? 275 : 144,
    child: Scaffold(
      primary: false,
      appBar: readingList
          ? null
          : AppBar(
              primary: false,
              leadingWidth: 64,
              leading: leading,
              actions: actions,
              title: const Text('Library'),
            ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text('Your shelves')),
            Builder(
              builder: (c) => ListTile(
                title: const Text('Library'),
                onTap: () => Navigator.pop(c),
              ),
            ),
          ],
        ),
      ),
      endDrawer: Drawer(
        child: Builder(
          builder: (c) => ListTile(
            title: const Text('Reading preferences'),
            trailing: const Icon(Icons.close),
            onTap: () => Navigator.pop(c),
          ),
        ),
      ),
      body: readingList
          ? CustomScrollView(
              primary: false,
              slivers: [
                SliverAppBar(
                  primary: false,
                  pinned: true,
                  leadingWidth: 64,
                  leading: leading,
                  actions: actions,
                  expandedHeight: 140,
                  toolbarHeight:
                      theme.appBarTheme.toolbarHeight ?? kToolbarHeight,
                  flexibleSpace: Builder(
                    builder: (context) {
                      final settings = context
                          .dependOnInheritedWidgetOfExactType<
                            FlexibleSpaceBarSettings
                          >()!;
                      final collapse =
                          ((settings.maxExtent - settings.currentExtent) /
                                  (settings.maxExtent - settings.minExtent))
                              .clamp(0.0, 1.0);
                      final style =
                          theme.appBarTheme.titleTextStyle ??
                          theme.textTheme.titleLarge!;
                      final textHeight =
                          MediaQuery.textScalerOf(context)
                              .scale(style.fontSize!) *
                          (style.height ?? 1.2);
                      final bottom = ((settings.minExtent - textHeight) / 2)
                          .clamp(0.0, settings.minExtent);
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: colors.outlineVariant.withValues(
                                alpha: collapse,
                              ),
                              width: 1,
                            ),
                          ),
                        ),
                        child: FlexibleSpaceBar(
                          centerTitle: false,
                          titlePadding: EdgeInsetsDirectional.lerp(
                            const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
                            EdgeInsetsDirectional.fromSTEB(64, 0, 64, bottom),
                            collapse,
                          ),
                          title: Text(
                            'Reading list',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: style,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  sliver: SliverList.builder(
                    itemCount: _readingList.length,
                    itemBuilder: _bookRow,
                  ),
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: _bookRow(context, 0),
            ),
    ),
  );
}

Widget _dialogButton(BuildContext context, String label, WidgetBuilder build) =>
    OutlinedButton(
      onPressed: () => showDialog<void>(context: context, builder: build),
      child: Text(label),
    );

Widget _menu(BuildContext context, {bool nativeControls = false}) =>
    SampleValue((details: true, order: 'Title'), (context, state, update) {
      void toggleDetails() =>
          update((details: !state.details, order: state.order));
      void sort(String value) => update((details: state.details, order: value));
      final entries = [
        if (nativeControls)
          CheckboxMenuButton(
            value: state.details,
            onChanged: (_) => toggleDetails(),
            child: const Text('Show details'),
          )
        else
          selectedMenuOption(
            context,
            'Show details',
            selected: state.details,
            onPressed: toggleDetails,
          ),
        for (final option in ['Title', 'Author'])
          if (nativeControls)
            radioMenuOption<String>(
              value: option,
              groupValue: state.order,
              onChanged: (v) {
                if (v != null) sort(v);
              },
              label: Text(option),
            )
          else
            selectedMenuOption(
              context,
              option,
              selected: state.order == option,
              onPressed: () => sort(option),
            ),
        MenuItemButton(
          style: menuEntryStyle(context, false),
          onPressed: () => update((details: true, order: 'Title')),
          child: const MenuAcceleratorLabel('&Reset'),
        ),
      ];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              MenuBar(
                children: [
                  SubmenuButton(
                    style: menuTriggerStyle(context),
                    menuStyle: menuPanelStyle,
                    trailingIcon: const Icon(Icons.expand_more_rounded),
                    menuChildren: entries,
                    child: const Text('View'),
                  ),
                ],
              ),
              MenuAnchor(
                menuChildren: entries,
                style: menuPanelStyle,
                builder: (_, controller, _) => IntrinsicWidth(
                  child: MenuItemButton(
                    style: menuTriggerStyle(context),
                    onPressed: () => controller.isOpen
                        ? controller.close()
                        : controller.open(),
                    trailingIcon: const Icon(Icons.expand_more_rounded),
                    child: Text('Sort by ${state.order.toLowerCase()}'),
                  ),
                ),
              ),
            ],
          ),
          if (state.details) ...[
            const SizedBox(height: 8),
            const Text('Showing book details'),
          ],
        ],
      );
    });

Widget materialDialogSamples(
  BuildContext context, {
  WidgetBuilder? aboutBuilder,
}) => SampleValue('Library', (context, shelf, chooseShelf) {
  return Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      _dialogButton(context, 'Dialog', readingSessionDialog),
      _dialogButton(context, 'Alert', _sessionAlert),
      OutlinedButton(
        onPressed: () async {
          final choice = await showDialog<String>(
            context: context,
            builder: (context) => SimpleDialog(
              title: const Text('Choose a shelf'),
              contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                for (final place in _places)
                  Semantics(
                    selected: place == shelf,
                    child: SimpleDialogOption(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.pop(context, place),
                      child: menuOptionFace(
                        place,
                        selected: place == shelf,
                        minHeight: 48,
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FilledButton.tonal(
                    style: dialogSecondaryStyle(context),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      MaterialLocalizations.of(context).closeButtonLabel,
                    ),
                  ),
                ),
              ],
            ),
          );
          if (context.mounted && choice != null) chooseShelf(choice);
        },
        child: const Text('Options'),
      ),
      _dialogButton(
        context,
        'About',
        aboutBuilder ??
            (_) => const AboutDialog(
              applicationName: 'Widget gallery',
              applicationVersion: '1.0',
            ),
      ),
    ],
  );
});

Widget readingSessionDialog(BuildContext context) {
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  return Dialog(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: colors.secondaryContainer,
            foregroundColor: colors.onSecondaryContainer,
            child: const Icon(Icons.menu_book_rounded),
          ),
          const SizedBox(height: 16),
          Semantics(
            namesRoute: true,
            header: true,
            child: Text(
              'Reading session',
              style: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your reading session is ready.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _sessionAlert(BuildContext context) {
  final theme = Theme.of(context);
  return AlertDialog(
    scrollable: true,
    icon: Center(
      child: CircleAvatar(
        radius: 24,
        backgroundColor: FeedbackKind.warning.background(theme),
        foregroundColor: FeedbackKind.warning.foreground(theme),
        child: const Icon(Icons.schedule_rounded),
      ),
    ),
    title: const Text('End this session?', textAlign: TextAlign.center),
    content: const Text(
      'Your reading progress will be saved.',
      textAlign: TextAlign.center,
    ),
    actions: [
      DialogActionPair(
        secondary: FilledButton.tonal(
          style: dialogSecondaryStyle(context),
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        primary: FilledButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Reading session ended')),
            );
          },
          child: const Text('End session', textAlign: TextAlign.center),
        ),
      ),
    ],
  );
}
