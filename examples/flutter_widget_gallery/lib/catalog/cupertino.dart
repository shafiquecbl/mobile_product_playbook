import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../sample_value.dart';
import '../specimen.dart';

Specimen _entry(String name, String family, WidgetBuilder build) =>
    Specimen(name, SdkLibrary.cupertino, family, build);
const _choices = {0: Text('Day'), 1: Text('Week'), 2: Text('Month')};
const _names = ['Amber', 'Cobalt', 'Sage'];
const _tabs = [
  BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: 'Library'),
  BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Saved'),
];

Widget _dates(BuildContext context, CupertinoDatePickerMode mode) => SizedBox(
  height: 205,
  child: CupertinoDatePicker(
    mode: mode,
    initialDateTime: DateTime(2026, 6, 12, 10),
    onDateTimeChanged: (_) {},
  ),
);

Widget _sheet(BuildContext context) => CupertinoButton.filled(
  child: const Text('Choose location'),
  onPressed: () => showCupertinoModalPopup<void>(
    context: context,
    builder: (context) => CupertinoActionSheet(
      title: const Text('Location'),
      actions: [
        for (final name in ['Gallery', 'Studio'])
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: Text(name),
          ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
    ),
  ),
);

Widget _alert(BuildContext context) => CupertinoButton.filled(
  child: const Text('Review changes'),
  onPressed: () => showCupertinoDialog<void>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      title: const Text('Save changes?'),
      content: const Text('Your edits will be kept in this collection.'),
      actions: [
        for (final action in ['Cancel', 'Save'])
          CupertinoDialogAction(
            isDefaultAction: action == 'Save',
            onPressed: () => Navigator.pop(context),
            child: Text(action),
          ),
      ],
    ),
  ),
);

Widget _picker(BuildContext context) => SizedBox(
  height: 164,
  child: CupertinoPicker(
    itemExtent: 38,
    onSelectedItemChanged: (_) {},
    selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(),
    children: [for (final name in _names) Center(child: Text(name))],
  ),
);

Widget _menu(BuildContext context) => SampleValue(
  'Choose a view',
  (context, caption, change) => CupertinoMenuAnchor(
    menuChildren: [
      CupertinoMenuItem(
        onPressed: () => change('Day'),
        child: const Text('Day'),
      ),
      const CupertinoMenuDivider(),
      CupertinoMenuItem(
        onPressed: () => change('Week'),
        child: const Text('Week'),
      ),
    ],
    builder: (context, controller, _) => CupertinoButton.filled(
      onPressed: () =>
          controller.isOpen ? controller.close() : controller.open(),
      child: Text(caption),
    ),
  ),
);

Widget _contextMenu(BuildContext context) => Column(
  children: [
    const Text('Touch and hold the swatch'),
    const SizedBox(height: 16),
    CupertinoContextMenu(
      actions: [
        CupertinoContextMenuAction(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
      child: const ColoredBox(
        color: CupertinoColors.activeBlue,
        child: SizedBox(width: 112, height: 96),
      ),
    ),
  ],
);

Widget _listTile(BuildContext context) => CupertinoListSection.insetGrouped(
  children: [
    CupertinoListTile(
      title: const Text('Studio'),
      subtitle: const Text('Members and access'),
      leading: const Icon(Icons.people_outline),
      trailing: const CupertinoListTileChevron(),
      onTap: () => _showDetails(context),
    ),
  ],
);

void _showDetails(BuildContext context) => Navigator.push(
  context,
  CupertinoPageRoute<void>(
    builder: (context) => CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Studio')),
      child: SafeArea(
        child: Center(
          child: CupertinoButton(
            child: const Text('Return to example'),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
    ),
  ),
);

Widget _form(BuildContext context) => CupertinoFormSection.insetGrouped(
  header: const Text('ACCOUNT'),
  children: [
    const CupertinoFormRow(prefix: Text('Region'), child: Text('North')),
    CupertinoTextFormFieldRow(
      prefix: const Text('Name'),
      placeholder: 'Studio name',
    ),
  ],
);

Widget _nav(BuildContext context) => CupertinoNavigationBar(
  leading: CupertinoNavigationBarBackButton(
    onPressed: () => Navigator.maybePop(context),
  ),
  middle: const Text('Collection'),
  trailing: const Icon(Icons.bookmark_border),
);

Widget _sliver(BuildContext context) => SizedBox(
  height: 340,
  child: CustomScrollView(
    physics: const BouncingScrollPhysics(
      parent: AlwaysScrollableScrollPhysics(),
    ),
    slivers: [
      const CupertinoSliverNavigationBar(
        largeTitle: Text('Collection'),
        automaticallyImplyLeading: false,
      ),
      CupertinoSliverRefreshControl(
        onRefresh: () =>
            Future<void>.delayed(const Duration(milliseconds: 650)),
      ),
      SliverList.builder(
        itemCount: 25,
        itemBuilder: (_, index) =>
            CupertinoListTile(title: Text('Study ${index + 1}')),
      ),
    ],
  ),
);

Widget _contextField(BuildContext context) => const CupertinoTextField(
  placeholder: 'Type, then select a word',
  minLines: 2,
  maxLines: 4,
);

final List<Specimen> cupertinoSpecimens = [
  _entry(
    'CupertinoActivityIndicator',
    'Progress',
    (_) => const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CupertinoActivityIndicator(),
        CupertinoActivityIndicator.partiallyRevealed(progress: .65),
      ],
    ),
  ),
  _entry(
    'CupertinoLinearActivityIndicator',
    'Progress',
    (_) => SampleValue<double>(
      .4,
      (_, progress, change) => Column(
        children: [
          CupertinoLinearActivityIndicator(progress: progress),
          CupertinoSlider(value: progress, onChanged: change),
        ],
      ),
    ),
  ),
  _entry(
    'CupertinoButton',
    'Actions',
    (_) => SampleValue(
      0,
      (_, count, change) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          CupertinoButton(
            onPressed: () => change(count + 1),
            child: Text('Plain $count'),
          ),
          CupertinoButton.tinted(
            onPressed: () => change(count + 1),
            child: const Text('Tinted'),
          ),
          CupertinoButton.filled(
            onPressed: () => change(count + 1),
            child: const Text('Filled'),
          ),
          const CupertinoButton(onPressed: null, child: Text('Disabled')),
        ],
      ),
    ),
  ),
  _entry(
    'CupertinoSwitch',
    'Selection',
    (_) => SampleValue(
      true,
      (_, value, change) => Center(
        child: CupertinoSwitch(value: value, onChanged: change),
      ),
    ),
  ),
  _entry(
    'CupertinoCheckbox',
    'Selection',
    (_) => SampleValue<bool?>(
      null,
      (_, value, change) => Center(
        child: CupertinoCheckbox(
          tristate: true,
          value: value,
          onChanged: change,
        ),
      ),
    ),
  ),
  _entry(
    'CupertinoRadio',
    'Selection',
    (_) => SampleValue(
      0,
      (_, value, change) => RadioGroup<int>(
        groupValue: value,
        onChanged: (v) => change(v!),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final choice in _choices.entries) ...[
              CupertinoRadio<int>(value: choice.key),
              choice.value,
            ],
          ],
        ),
      ),
    ),
  ),
  _entry(
    'CupertinoSegmentedControl',
    'Selection',
    (_) => SampleValue(
      0,
      (_, value, change) => CupertinoSegmentedControl<int>(
        groupValue: value,
        children: _choices,
        onValueChanged: change,
      ),
    ),
  ),
  _entry(
    'CupertinoSlidingSegmentedControl',
    'Selection',
    (_) => SampleValue(
      0,
      (_, value, change) => CupertinoSlidingSegmentedControl<int>(
        groupValue: value,
        children: _choices,
        onValueChanged: (v) => change(v!),
      ),
    ),
  ),
  _entry(
    'CupertinoFocusHalo',
    'Focus',
    (context) => CupertinoFocusHalo.withRect(
      child: SampleValue(
        0,
        (_, value, change) => CupertinoButton(
          onPressed: () => change(value + 1),
          child: Text('Focus or tap · $value'),
        ),
      ),
    ),
  ),
  _entry(
    'CupertinoSlider',
    'Selection',
    (_) => SampleValue(
      .4,
      (_, value, change) => CupertinoSlider(value: value, onChanged: change),
    ),
  ),
  _entry('CupertinoTextField', 'Input', _contextField),
  _entry(
    'CupertinoSearchTextField',
    'Input',
    (_) => const CupertinoSearchTextField(placeholder: 'Search the collection'),
  ),
  _entry('CupertinoTextFormFieldRow', 'Input', _form),
  _entry('CupertinoFormSection', 'Grouping', _form),
  _entry('CupertinoFormRow', 'Grouping', _form),
  _entry(
    'CupertinoDatePicker',
    'Pickers',
    (context) => _dates(context, CupertinoDatePickerMode.dateAndTime),
  ),
  _entry(
    'CupertinoTimerPicker',
    'Pickers',
    (_) => SizedBox(
      height: 216,
      child: CupertinoTimerPicker(onTimerDurationChanged: (_) {}),
    ),
  ),
  _entry('CupertinoPicker', 'Pickers', _picker),
  _entry('CupertinoPickerDefaultSelectionOverlay', 'Pickers', _picker),
  _entry('CupertinoActionSheet', 'Sheets', _sheet),
  _entry('CupertinoActionSheetAction', 'Sheets', _sheet),
  _entry('CupertinoAlertDialog', 'Dialogs', _alert),
  _entry('CupertinoDialogAction', 'Dialogs', _alert),
  _entry(
    'CupertinoPopupSurface',
    'Surfaces',
    (_) => const CupertinoPopupSurface(
      child: Padding(
        padding: EdgeInsets.all(28),
        child: Text('Collection options'),
      ),
    ),
  ),
  _entry('CupertinoContextMenu', 'Menus', _contextMenu),
  _entry('CupertinoContextMenuAction', 'Menus', _contextMenu),
  _entry('CupertinoMenuAnchor', 'Menus', _menu),
  _entry('CupertinoMenuItem', 'Menus', _menu),
  _entry('CupertinoMenuDivider', 'Menus', _menu),
  _entry('CupertinoListSection', 'Lists', _listTile),
  _entry('CupertinoListTile', 'Lists', _listTile),
  _entry('CupertinoListTileChevron', 'Lists', _listTile),
  _entry(
    'CupertinoExpansionTile',
    'Lists',
    (_) => const CupertinoExpansionTile(
      title: Text('Studio hours'),
      child: Text('Monday to Friday · 9–5'),
    ),
  ),
  _entry('CupertinoNavigationBar', 'Navigation', _nav),
  _entry('CupertinoNavigationBarBackButton', 'Navigation', _nav),
  _entry(
    'CupertinoPageScaffold',
    'Navigation',
    (context) => CupertinoButton.filled(
      onPressed: () => _showDetails(context),
      child: const Text('Open studio'),
    ),
  ),
  _entry('CupertinoSliverNavigationBar', 'Scrolling', _sliver),
  _entry('CupertinoSliverRefreshControl', 'Scrolling', _sliver),
  _entry(
    'CupertinoScrollbar',
    'Scrolling',
    (_) => SizedBox(
      height: 237,
      child: CupertinoScrollbar(
        child: ListView.builder(
          itemCount: 45,
          itemBuilder: (_, index) =>
              CupertinoListTile(title: Text('Edition ${index + 1}')),
        ),
      ),
    ),
  ),
  _entry(
    'CupertinoTabBar',
    'Navigation',
    (_) => SampleValue(
      0,
      (_, value, change) =>
          CupertinoTabBar(items: _tabs, currentIndex: value, onTap: change),
    ),
  ),
  _entry(
    'CupertinoTabScaffold',
    'Navigation',
    (_) => SizedBox(
      height: 230,
      child: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(items: _tabs),
        tabBuilder: (_, index) => CupertinoTabView(
          builder: (_) => Center(child: Text(_tabs[index].label!)),
        ),
      ),
    ),
  ),
];
