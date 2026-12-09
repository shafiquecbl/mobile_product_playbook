import 'package:material_ui/material_ui.dart';

import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../sample_value.dart';
import '../segmented_sample.dart';
import '../specimen.dart';
import 'inventory_tables.dart';
import 'collection_stepper.dart';
import 'divider_samples.dart';
import 'slider_samples.dart';
import 'ink_grid_samples.dart';
import 'reading_scroll_sample.dart';
import 'batch_samples.dart';

Specimen _sample(String name, String category, WidgetBuilder build) =>
    Specimen(name, SdkLibrary.material, category, build);

const _options = ['Amber', 'Cobalt', 'Sage'];

Widget _buttons(String name) => SampleValue(0, (context, value, change) {
  final theme = Theme.of(context);
  final legacy = ButtonTheme.of(context);
  final legacyLabel = Text(value == 0 ? 'Add item' : 'Added · $value');
  void press() => change(value + 1);
  final label = Text('Add · $value');
  return Wrap(
    spacing: 10,
    runSpacing: 10,
    children: switch (name) {
      'FilledButton' => [
        FilledButton(onPressed: press, child: label),
        FilledButton.tonalIcon(
          onPressed: press,
          icon: const Icon(Icons.add),
          label: label,
        ),
      ],
      'ElevatedButton' => [
        ElevatedButton(onPressed: press, child: label),
        ElevatedButton.icon(
          onPressed: press,
          icon: const Icon(Icons.add),
          label: label,
        ),
      ],
      'TextButton' => [
        TextButton(onPressed: press, child: label),
        TextButton.icon(
          onPressed: press,
          icon: const Icon(Icons.add),
          label: label,
        ),
      ],
      'OutlinedButton' => [
        OutlinedButton(onPressed: press, child: label),
        OutlinedButton.icon(
          onPressed: press,
          icon: const Icon(Icons.add),
          label: label,
        ),
      ],
      'IconButton' => [
        IconButton(
          style: AppMaterialTheme.plainIconButtonStyle(),
          tooltip: 'Like',
          onPressed: press,
          icon: Icon(value.isOdd ? Icons.favorite : Icons.favorite_border),
        ),
        IconButton.filled(
          tooltip: 'Add',
          onPressed: press,
          icon: const Icon(Icons.add),
        ),
        IconButton.outlined(
          tooltip: 'Edit',
          onPressed: press,
          icon: const Icon(Icons.edit_outlined),
        ),
        label,
      ],
      'FloatingActionButton' => [
        FloatingActionButton(
          heroTag: null,
          onPressed: press,
          child: const Icon(Icons.add),
        ),
        FloatingActionButton.small(
          heroTag: null,
          onPressed: press,
          child: const Icon(Icons.add),
        ),
        FloatingActionButton.extended(
          heroTag: null,
          onPressed: press,
          label: label,
        ),
      ],
      'MaterialButton' => [
        MaterialButton(
          color: theme.colorScheme.primary,
          textColor: theme.colorScheme.onPrimary,
          elevation: 0,
          highlightElevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          onPressed: press,
          child: legacyLabel,
        ),
      ],
      'RawMaterialButton' => [
        RawMaterialButton(
          onPressed: press,
          fillColor: theme.cardColor,
          textStyle: theme.textTheme.labelLarge,
          shape: legacy.shape,
          constraints: theme.visualDensity.effectiveConstraints(
            legacy.constraints,
          ),
          padding: legacy.padding,
          elevation: 0,
          highlightElevation: 0,
          hoverElevation: 0,
          focusElevation: 0,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add_rounded, size: 20),
              const SizedBox(width: 8),
              legacyLabel,
            ],
          ),
        ),
      ],
      'ButtonBar' => [
        LayoutBuilder(
          builder: (context, constraints) {
            final stack =
                constraints.maxWidth < 260 ||
                MediaQuery.textScalerOf(context).scale(16) > 22;
            final width = stack
                ? constraints.maxWidth
                : (constraints.maxWidth - 8) / 2;
            // This catalogue entry demonstrates the legacy ButtonBar itself.
            // ignore: deprecated_member_use
            return ButtonBar(
              overflowButtonSpacing: 8,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(end: stack ? 0 : 8),
                  child: SizedBox(
                    width: width,
                    child: FilledButton.tonal(
                      onPressed: value == 0 ? null : () => change(0),
                      child: const Text('Reset'),
                    ),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: FilledButton(
                    onPressed: press,
                    child: Text('Add item · $value'),
                  ),
                ),
              ],
            );
          },
        ),
      ],
      _ => throw StateError('Unknown button $name'),
    },
  );
});

Widget _chips(String name) {
  if (name == 'ChoiceChip') {
    return SampleValue('Short', (context, current, change) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final label in ['Short', 'Detailed'])
            ChoiceChip(
              label: Text(label),
              selected: current == label,
              showCheckmark: false,
              avatar: current == label
                  ? const Icon(Icons.check_circle_rounded)
                  : null,
              onSelected: (_) => change(label),
            ),
        ],
      );
    });
  }
  if (name == 'FilterChip') {
    return SampleValue(
      <String>{'Saved'},
      (context, active, change) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final label in ['Saved', 'Unread'])
            FilterChip(
              label: Text(label),
              selected: active.contains(label),
              onSelected: (selected) {
                final next = Set.of(active);
                if (selected) {
                  next.add(label);
                } else {
                  next.remove(label);
                }
                change(next);
              },
            ),
        ],
      ),
    );
  }
  if (name == 'InputChip') {
    // A null value means the tag was removed.
    return SampleValue<bool?>(
      false,
      (_, selected, change) => Wrap(
        children: [
          if (selected == null)
            ActionChip(
              onPressed: () => change(false),
              avatar: const Icon(Icons.add),
              label: const Text('Add Design'),
            )
          else
            InputChip(
              label: const Text('Design'),
              selected: selected,
              onSelected: change,
              onDeleted: () => change(null),
            ),
        ],
      ),
    );
  }
  return SampleValue(
    false,
    (context, value, change) => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        switch (name) {
          'Chip' => const Chip(
            avatar: Icon(Icons.local_offer_outlined),
            label: Text('Studio'),
          ),
          'ActionChip' => ActionChip(
            // An ActionChip has no selected property. Reflect the saved bookmark
            // using the same state colors as the selectable chips.
            color: value
                ? WidgetStateProperty.resolveWith(
                    (states) =>
                        ChipTheme.of(context).color
                            ?.resolve({...states, WidgetState.selected}),
                  )
                : null,
            avatar: Icon(
              value
                  ? Icons.bookmark_remove_outlined
                  : Icons.bookmark_add_outlined,
            ),
            label: Text(value ? 'Remove bookmark' : 'Bookmark'),
            onPressed: () => change(!value),
          ),
          'RawChip' => RawChip(
            label: const Text('Priority'),
            selected: value,
            onSelected: change,
          ),
          _ => throw StateError('Unknown chip $name'),
        },
        if (name == 'RawChip')
          const RawChip(isEnabled: false, label: Text('Unavailable')),
      ],
    ),
  );
}

Widget _binary(String name) => SampleValue<bool>(
  true,
  (_, v, change) => Center(
    child: switch (name) {
      'Switch' => Switch(value: v, onChanged: change),
      'SwitchListTile' => SwitchListTile(
        title: const Text('Notifications'),
        value: v,
        onChanged: change,
      ),
      'Checkbox' => Checkbox(value: v, onChanged: (v) => change(v!)),
      'CheckboxListTile' => CheckboxListTile(
        title: const Text('Include archived work'),
        value: v,
        onChanged: (v) => change(v!),
      ),
      _ => throw StateError('Unknown control $name'),
    },
  ),
);

Widget _choices(String name) {
  if (name == 'ToggleButtons') {
    return SampleValue(
      <bool>[true, false, true],
      (_, values, change) => ToggleButtons(
        isSelected: values,
        onPressed: (i) => change([...values]..[i] = !values[i]),
        children: const [
          Icon(Icons.format_bold, semanticLabel: 'Bold'),
          Icon(Icons.format_italic, semanticLabel: 'Italic'),
          Icon(Icons.format_underline, semanticLabel: 'Underline'),
        ],
      ),
    );
  }
  return SampleValue(
    1,
    (context, current, select) => switch (name) {
      'SegmentedButton' => segmentedSample(
        context,
        labels: const ['Day', 'Week', 'Month'],
        selected: {current},
        onChanged: (v) => select(v.single),
      ),
      'Radio' => Card(
        child: RadioGroup<int>(
          groupValue: current,
          onChanged: (v) => select(v!),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Wrap(
              alignment: WrapAlignment.spaceAround,
              children: [
                for (final (i, label) in const ['Off', 'On'].indexed)
                  MergeSemantics(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: radioPaintScale,
                          transformHitTests: false,
                          child: Radio<int>(value: i),
                        ),
                        const SizedBox(width: 10),
                        InkWell(
                          canRequestFocus: false,
                          excludeFromSemantics: true,
                          onTap: () => select(i),
                          child: Text(label),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      'RadioListTile' => Card(
        child: RadioGroup<int>(
          groupValue: current,
          onChanged: (v) => select(v!),
          child: Column(
            children: [
              for (final (i, label) in const ['Short', 'Detailed'].indexed) ...[
                if (i > 0) const Divider(indent: 16, endIndent: 16),
                RadioListTile<int>(
                  value: i,
                  controlAffinity: ListTileControlAffinity.trailing,
                  radioScaleFactor: radioPaintScale,
                  title: Text(label),
                  subtitle: Text(
                    i == 0 ? 'Key points only' : 'Include explanations',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      _ => throw StateError('Unknown choice control $name'),
    },
  );
}

Widget _snack(BuildContext context) => FilledButton(
  onPressed: () =>
      ScaffoldMessenger.of(context).showSnackBar(collectionNotice()),
  child: const Text('Show message'),
);

final List<Specimen> materialControls = [
  for (final name in [
    'FilledButton',
    'ElevatedButton',
    'OutlinedButton',
    'TextButton',
    'IconButton',
    'FloatingActionButton',
    'MaterialButton',
    'RawMaterialButton',
    'ButtonBar',
  ])
    _sample(name, 'Actions', (_) => _buttons(name)),
  for (final name in [
    'ActionChip',
    'ChoiceChip',
    'FilterChip',
    'InputChip',
    'RawChip',
    'Chip',
  ])
    _sample(name, 'Chips', (_) => _chips(name)),
  for (final name in [
    'Checkbox',
    'CheckboxListTile',
    'Switch',
    'SwitchListTile',
  ])
    _sample(name, 'Selection', (_) => _binary(name)),
  for (final name in [
    'Radio',
    'RadioListTile',
    'SegmentedButton',
    'ToggleButtons',
  ])
    _sample(name, 'Selection', (_) => _choices(name)),
  _sample(
    'Slider',
    'Selection',
    (context) => Column(
      children: [volumeSlider(), steppedSlider(), disabledSlider(context)],
    ),
  ),
  _sample('RangeSlider', 'Selection', (_) => sessionRangeSlider()),
  _sample(
    'AnimatedIcon',
    'Icons',
    (_) => SampleValue(
      false,
      (context, v, change) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: v ? 1 : 0),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 320),
          builder: (_, t, _) => IconButton.filledTonal(
            tooltip: v ? 'Close menu icon' : 'Open menu icon',
            onPressed: () => change(!v),
            icon: AnimatedIcon(
              icon: AnimatedIcons.menu_close,
              progress: AlwaysStoppedAnimation(t),
            ),
          ),
        ),
      ),
    ),
  ),
  _sample(
    'TextField',
    'Input',
    (_) => const TextField(
      maxLines: 3,
      minLines: 1,
      decoration: InputDecoration(
        labelText: 'Collection title',
        border: OutlineInputBorder(),
      ),
    ),
  ),
  _sample(
    'TextFormField',
    'Input',
    (_) => TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (v) =>
          (v ?? '').trim().length < 3 ? 'Use at least 3 characters' : null,
      decoration: const InputDecoration(labelText: 'Collection title'),
    ),
  ),
  _sample(
    'InputDecorator',
    'Input',
    (_) => const InputDecorator(
      decoration: InputDecoration(labelText: 'Collection'),
      child: Text('Field studies'),
    ),
  ),
  _sample(
    'Card',
    'Surfaces',
    (_) => const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(child: ListTile(title: Text('Elevated'))),
        Card.filled(child: ListTile(title: Text('Filled'))),
        Card.outlined(child: ListTile(title: Text('Outlined'))),
      ],
    ),
  ),
  _sample('ListTile', 'Lists', collectionRow),
  _sample(
    'CircleAvatar',
    'Content',
    (context) => Center(child: initialsAvatar(context)),
  ),
  _sample(
    'Badge',
    'Content',
    (_) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [notificationBadge(), messageBadge()],
    ),
  ),
  _sample('Divider', 'Surfaces', horizontalDividers),
  _sample('VerticalDivider', 'Surfaces', verticalDivider),
  for (final name in [
    'Ink',
    'InkWell',
    'InkResponse',
    'TableRowInkWell',
    'Material',
  ])
    _sample(name, 'Surfaces', (_) => inkSample(name)),
  for (final name in ['GridTile', 'GridTileBar'])
    _sample(name, 'Collections', landscapeTiles),
  _sample(
    'ExpandIcon',
    'Actions',
    (_) => SampleValue(
      false,
      (context, expanded, change) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Reading details',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Semantics(
                label: 'Reading details',
                expanded: expanded,
                child: ExpandIcon(
                  isExpanded: expanded,
                  onPressed: (value) => change(!value),
                ),
              ),
            ],
          ),
          AnimatedSize(
            alignment: AlignmentDirectional.topStart,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 200),
            child: expanded
                ? const Text('Field notes · 12 pages')
                : const SizedBox.shrink(),
          ),
        ],
      ),
    ),
  ),
  _sample('ExpansionTile', 'Lists', openingTimes),
  _sample('ExpansionPanelList', 'Lists', studySessions),
  _sample(
    'MergeableMaterial',
    'Surfaces',
    (_) => SampleValue(false, (context, joined, setJoined) {
      final theme = Theme.of(context);
      MaterialSlice slice(String label, IconData icon, {required bool first}) {
        final override = ThemeGeometry.of(context).radius;
        final corner = override ?? 16;
        final radius = !joined
            ? BorderRadius.circular(corner)
            : first
            ? AppRadius.top(corner)
            : AppRadius.bottom(corner);
        return MaterialSlice(
          key: ValueKey(label),
          color: Colors.transparent,
          child: AnimatedContainer(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : kThemeAnimationDuration,
            decoration: ShapeDecoration(
              color: theme.cardColor,
              shape: override == null
                  ? RoundedSuperellipseBorder(borderRadius: radius)
                  : RoundedRectangleBorder(borderRadius: radius),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: ListTile(
                // The animated slice owns this row's joining corners and fill.
                tileColor: Colors.transparent,
                selectedTileColor: Colors.transparent,
                leading: Icon(icon, color: theme.colorScheme.secondary),
                title: Text(label),
              ),
            ),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MergeableMaterial(
            elevation: 0,
            children: [
              slice('Prints', Icons.photo_outlined, first: true),
              if (!joined) const MaterialGap(key: ValueKey('gap'), size: 12),
              slice(
                'Editions',
                Icons.collections_bookmark_outlined,
                first: false,
              ),
            ],
          ),
          TextButton(
            onPressed: () => setJoined(!joined),
            child: Text(joined ? 'Separate sections' : 'Join sections'),
          ),
        ],
      );
    }),
  ),
  _sample('Stepper', 'Progress', collectionStepper),
  for (final name in ['LinearProgressIndicator', 'CircularProgressIndicator'])
    _sample(
      name,
      'Progress',
      (_) => SampleValue(
        .45,
        (_, v, change) => Column(
          children: [
            name == 'LinearProgressIndicator'
                ? LinearProgressIndicator(value: v)
                : CircularProgressIndicator(value: v),
            Slider(value: v, onChanged: change),
          ],
        ),
      ),
    ),
  _sample(
    'RefreshProgressIndicator',
    'Progress',
    (context) => Center(
      child: RefreshProgressIndicator(
        value: .65,
        color: Theme.of(context).colorScheme.secondary,
        elevation: 0,
        indicatorPadding: const EdgeInsets.all(8),
        indicatorMargin: EdgeInsets.zero,
      ),
    ),
  ),
  for (final name in ['RefreshIndicator', 'Scrollbar'])
    _sample(name, 'Scrolling', (_) => const ReadingScrollSample()),
  _sample(
    'ReorderableListView',
    'Collections',
    (_) => SampleValue(
      [..._options],
      (_, items, change) => SizedBox(
        height: 210,
        child: ReorderableListView.builder(
          primary: false,
          buildDefaultDragHandles: false,
          proxyDecorator: (child, index, animation) => Card(child: child),
          itemCount: items.length,
          itemBuilder: (_, i) => ListTile(
            key: ValueKey(items[i]),
            title: Text(items[i]),
            leading: ReorderableDragStartListener(
              index: i,
              child: const Icon(Icons.drag_indicator),
            ),
          ),
          onReorderItem: (from, to) {
            final next = [...items];
            next.insert(to, next.removeAt(from));
            change(next);
          },
        ),
      ),
    ),
  ),
  _sample(
    'CarouselView',
    'Collections',
    (_) => SizedBox(
      height: 180,
      child: CarouselView(
        itemSnapping: true,
        itemExtent: 180,
        children: [for (final label in _options) Center(child: Text(label))],
      ),
    ),
  ),
  _sample('DataTable', 'Tables', stockOverview),
  _sample('PaginatedDataTable', 'Tables', (_) => const EditionInventory()),
  _sample('Tooltip', 'Feedback', bookmarkTip),
  for (final name in ['SnackBar', 'SnackBarAction'])
    _sample(name, 'Feedback', _snack),
  _sample(
    'MaterialBanner',
    'Feedback',
    (context) => FilledButton(
      child: const Text('Show banner'),
      onPressed: () => ScaffoldMessenger.of(context).showMaterialBanner(
        editionNotice(
          context,
          () => ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
        ),
      ),
    ),
  ),
  _sample(
    'SelectableText',
    'Text',
    (_) => const SelectableText(
      'Press and hold or drag to select the words in this field note.',
    ),
  ),
  _sample(
    'SelectionArea',
    'Text',
    (_) => const SelectionArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Field notes'),
          Text('Drag across both lines to select text.'),
        ],
      ),
    ),
  ),
];
