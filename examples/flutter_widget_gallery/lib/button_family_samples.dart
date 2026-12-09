import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'radio_menu_sample.dart';
import 'editing_toolbar_samples.dart';

import 'catalogue_page.dart';
import 'review_section.dart';
import 'widget_sample.dart';
import 'menu_option_face.dart';
import 'sample_value.dart';
import 'segmented_sample.dart';

class ButtonFamilySamples extends StatefulWidget {
  const ButtonFamilySamples({
    super.key,
    required this.showInfo,
    required this.anchors,
  });
  final VoidCallback showInfo;
  final Map<String, GlobalKey> anchors;
  static const groups = [
    'Floating actions',
    'Selection buttons',
    'Menus and dropdowns',
    'Submenu',
    'Navigation buttons',
    'Text editing buttons',
    'Legacy buttons',
  ];
  static const types = {
    'FloatingActionButton',
    'SegmentedButton',
    'ToggleButtons',
    'Radio',
    'RadioListTile',
    'PopupMenuButton',
    'DropdownButton',
    'DropdownButtonFormField',
    'MenuItemButton',
    'CheckboxMenuButton',
    'RadioMenuButton',
    'SubmenuButton',
    'BackButton',
    'CloseButton',
    'DrawerButton',
    'EndDrawerButton',
    'TextSelectionToolbarTextButton',
    'DesktopTextSelectionToolbarButton',
    'RawMaterialButton',
    'MaterialButton',
  };
  @override
  State<ButtonFamilySamples> createState() => _ButtonFamilySamplesState();
}

class _ButtonFamilySamplesState extends State<ButtonFamilySamples> {
  int additions = 0;
  bool showLabels = true, backVisible = true, closeVisible = true;
  String order = 'Name';
  Widget group(String title, List<Widget> children) => ReviewSection(
    title,
    Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    key: widget.anchors[title],
  );
  Widget inline(String name, Widget child) => WidgetSample(
    name,
    Align(alignment: AlignmentDirectional.centerStart, child: child),
  );
  Widget sdk(String name) => WidgetSample(
    name,
    specimens.firstWhere((s) => s.name == name).build(context),
  );
  void add() => setState(() => additions++);
  @override
  Widget build(BuildContext context) => Column(
    children: [
      group('Floating actions', [
        Text('Items added · $additions'),
        const SizedBox(height: 8),
        inline(
          'FloatingActionButton.small',
          FloatingActionButton.small(
            heroTag: null,
            tooltip: 'Add item',
            onPressed: add,
            child: const Icon(Icons.add),
          ),
        ),
        inline(
          'FloatingActionButton',
          FloatingActionButton(
            heroTag: null,
            tooltip: 'Add item',
            onPressed: add,
            child: const Icon(Icons.add),
          ),
        ),
        inline(
          'FloatingActionButton.large',
          FloatingActionButton.large(
            heroTag: null,
            tooltip: 'Add item',
            onPressed: add,
            child: const Icon(Icons.add),
          ),
        ),
        inline(
          'FloatingActionButton.extended',
          FloatingActionButton.extended(
            heroTag: null,
            onPressed: add,
            icon: const Icon(Icons.add),
            label: const Text('Add item'),
          ),
        ),
      ]),
      group('Selection buttons', [
        sdk('SegmentedButton'),
        WidgetSample(
          'SegmentedButton · multiple selection',
          SampleValue(
            <int>{0},
            (c, value, change) => segmentedSample(
              c,
              labels: const ['Days', 'Weeks'],
              selected: value,
              multiple: true,
              onChanged: change,
            ),
          ),
        ),
        sdk('ToggleButtons'),
        sdk('Radio'),
        sdk('RadioListTile'),
      ]),
      group('Menus and dropdowns', [
        inline(
          'PopupMenuButton',
          PopupMenuButton<String>(
            clipBehavior: ThemeGeometry.of(context).radius == null
                ? Clip.none
                : Clip.antiAlias,
            tooltip: 'Sort options',
            style: AppMaterialTheme.cardIconButtonStyle(context),
            padding: EdgeInsets.zero,
            offset: const Offset(0, 4),
            icon: const Icon(Icons.more_horiz_rounded),

            constraints: const BoxConstraints(minWidth: 192, maxWidth: 280),
            initialValue: order,
            onSelected: (v) => setState(() => order = v),
            itemBuilder: (_) => [
              for (final v in ['Name', 'Date'])
                selectionPopupItem(context, value: v, current: order, label: v),
            ],
          ),
        ),
        sdk('DropdownButton'),
        sdk('DropdownButtonFormField'),
        inline(
          'MenuItemButton',
          MenuItemButton(
            onPressed: widget.showInfo,
            child: const Text('View details'),
          ),
        ),
        inline(
          'CheckboxMenuButton',
          CheckboxMenuButton(
            value: showLabels,
            onChanged: (v) => setState(() => showLabels = v!),
            child: const Text('Show labels'),
          ),
        ),
        WidgetSample(
          'RadioMenuButton',
          Wrap(
            children: [
              for (final v in ['Name', 'Date'])
                radioMenuOption<String>(
                  value: v,
                  groupValue: order,
                  onChanged: (v) => setState(() => order = v!),
                  label: Text(v),
                ),
            ],
          ),
        ),
      ]),
      group('Submenu', [
        inline(
          'SubmenuButton',
          MenuBar(
            children: [
              SubmenuButton(
                style: menuTriggerStyle(context),
                trailingIcon: const Icon(Icons.expand_more_rounded),
                menuStyle: menuPanelStyle,
                menuChildren: [
                  for (final v in ['Name', 'Date'])
                    selectedMenuOption(
                      context,
                      v,
                      selected: order == v,
                      onPressed: () => setState(() => order = v),
                    ),
                ],
                child: Text('Sort by ${order.toLowerCase()}'),
              ),
            ],
          ),
        ),
      ]),
      group('Navigation buttons', [
        inline(
          'BackButton',
          backVisible
              ? BackButton(onPressed: () => setState(() => backVisible = false))
              : TextButton(
                  onPressed: () => setState(() => backVisible = true),
                  child: const Text('Reopen back preview'),
                ),
        ),
        inline(
          'CloseButton',
          closeVisible
              ? CloseButton(
                  onPressed: () => setState(() => closeVisible = false),
                )
              : TextButton(
                  onPressed: () => setState(() => closeVisible = true),
                  child: const Text('Reopen close preview'),
                ),
        ),
        inline('DrawerButton', const DrawerButton()),
        inline('EndDrawerButton', const EndDrawerButton()),
      ]),
      group('Text editing buttons', [const EditingToolbarSamples()]),
      group('Legacy buttons', [
        sdk('MaterialButton'),
        sdk('RawMaterialButton'),
      ]),
    ],
  );
}
