import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

enum Scene {
  studio(255),
  library(226),
  dropdown(252),
  calendar(494),
  table(355),
  mixer(337),
  preferences(345),
  dialog(370),
  popup(212),
  submenu(192),
  feedback(250);

  const Scene(this.height);
  final double height;
  bool get dark => index >= mixer.index;
}

class ReleaseSpecimen extends StatelessWidget {
  const ReleaseSpecimen(this.scene, {super.key});
  final Scene scene;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final colors = theme.colorScheme;
    const gap = SizedBox(height: 12);
    Widget heading(String title) => Text(title, style: text.titleLarge);
    Widget line(Widget start, Widget end) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [start, end],
    );
    Widget panel(List<Widget> children) => Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: children,
        ),
      ),
    );
    final selection = const ['All', 'Design', 'Saved'];
    Widget content() {
      switch (scene) {
        case Scene.studio:
          return panel([
            line(
              heading('Weekly focus'),
              SizedBox.square(
                dimension: 32,
                child: CircularProgressIndicator(value: .75, strokeWidth: 4),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('06', style: text.displayLarge),
                const SizedBox(width: 8),
                Text('/ 08 sessions', style: text.bodyMedium),
              ],
            ),
            gap,
            const LinearProgressIndicator(value: .75),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start next session'),
            ),
          ]);
        case Scene.library:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              DefaultTabController(
                length: 2,
                child: const TabBar(
                  tabs: [
                    Tab(text: 'Library'),
                    Tab(text: 'Activity'),
                  ],
                ),
              ),
              gap,
              Row(
                children: [
                  Expanded(
                    child: SearchBar(
                      leading: const Icon(Icons.search_rounded),
                      hintText: 'Search library',
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    tooltip: 'Add collection',
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              gap,
              Wrap(
                spacing: 8,
                children: [
                  for (final value in selection)
                    ChoiceChip(
                      label: Text(value),
                      selected: value == 'Design',
                      onSelected: (_) {},
                    ),
                ],
              ),
            ],
          );
        case Scene.dropdown:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              heading('Collection'),
              gap,
              DropdownButton<int>(
                value: 0,
                items: const [
                  DropdownMenuItem(value: 0, child: Text('Form and Field')),
                  DropdownMenuItem(value: 1, child: Text('Printed Matter')),
                  DropdownMenuItem(value: 2, child: Text('Colour Studies')),
                ],
                onChanged: (_) {},
              ),
            ],
          );
        case Scene.calendar:
          return ClipRRect(
            borderRadius: ThemeGeometry.of(context)
                .borderRadiusOr(AppRadius.r16),
            child: DateRangePickerDialog(
              firstDate: DateTime(2026, 12),
              lastDate: DateTime(2026, 12, 31),
              currentDate: DateTime(2026, 12, 4),
              initialDateRange: DateTimeRange(
                start: DateTime(2026, 12, 7),
                end: DateTime(2026, 12, 12),
              ),
              helpText: 'Session dates',
              initialEntryMode: DatePickerEntryMode.calendarOnly,
            ),
          );
        case Scene.table:
          return const _SessionsTable();
        case Scene.mixer:
          return panel([
            line(
              heading('Audio mix'),
              IconButton.filled(
                onPressed: () {},
                icon: const Icon(Icons.graphic_eq),
              ),
            ),
            line(const Text('Music'), Text('72%', style: text.headlineSmall)),
            Slider(value: .72, onChanged: (_) {}),
            gap,
            line(
              const Text('Frequency range'),
              Text('30–80%', style: text.labelLarge),
            ),
            RangeSlider(values: const RangeValues(.3, .8), onChanged: (_) {}),
            Align(
              alignment: Alignment.centerLeft,
              child: ToggleButtons(
                isSelected: const [true, false],
                onPressed: (_) {},
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Text('Stereo'),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Text('Mono'),
                  ),
                ],
              ),
            ),
          ]);
        case Scene.preferences:
          return RadioGroup<int>(
            groupValue: 1,
            onChanged: (_) {},
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                heading('Playback'),
                gap,
                panel([
                  RadioListTile<int>(
                    value: 1,
                    title: const Text('High quality'),
                  ),
                  CheckboxListTile(
                    value: true,
                    onChanged: (_) {},
                    title: const Text('Download on Wi-Fi'),
                  ),
                  SwitchListTile(
                    value: true,
                    onChanged: (_) {},
                    title: const Text('Autoplay'),
                  ),
                ]),
                gap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Radio<int>(value: 0),
                    Checkbox(value: true, onChanged: (_) {}),
                    Switch(value: false, onChanged: (_) {}),
                  ],
                ),
              ],
            ),
          );
        case Scene.dialog:
          return Center(
            child: FilledButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog.message(
                  tone: DialogTone.warning,
                  icon: const Icon(Icons.warning_amber_rounded),
                  title: const Text('Discard changes?'),
                  content: const Text(
                    'Your saved mix will stay as it was before you started editing.',
                  ),
                  actions: [
                    FilledButton.tonal(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Keep editing'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Discard'),
                    ),
                  ],
                ),
              ),
              child: const Text('Review changes'),
            ),
          );
        case Scene.popup:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              line(
                heading('Sort sessions'),
                PopupMenuButton<String>(
                  tooltip: 'Sort sessions',
                  position: PopupMenuPosition.under,
                  constraints: const BoxConstraints(minWidth: 205),
                  initialValue: 'Newest first',
                  onSelected: (_) {},
                  itemBuilder: (context) => [
                    for (final v in ['Newest first', 'Oldest first', 'Name'])
                      CheckedPopupMenuItem(
                        value: v,
                        checked: v == 'Newest first',
                        child: Text(v),
                      ),
                  ],
                ),
              ),
            ],
          );
        case Scene.submenu:
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MenuBar(
                children: [
                  SubmenuButton(
                    menuChildren: [
                      for (final v in ['PDF document', 'Audio file'])
                        MenuItemButton(onPressed: () {}, child: Text(v)),
                    ],
                    child: const Text('Export as'),
                  ),
                ],
              ),
            ],
          );
        case Scene.feedback:
          return Center(
            child: OutlinedButton(
              onPressed: () {
                final messenger = ScaffoldMessenger.of(context);
                messenger.showMaterialBanner(
                  MaterialBanner(
                    leading: Icon(
                      Icons.cloud_off_outlined,
                      color: colors.secondary,
                    ),
                    content: const Text('Working offline'),
                    actions: [
                      TextButton(
                        onPressed: () {},
                        child: const Text('Dismiss'),
                      ),
                    ],
                  ),
                );
                messenger.showSnackBar(
                  SnackBar(
                    content: const Text('Session archived'),
                    action: SnackBarAction(label: 'Undo', onPressed: () {}),
                  ),
                );
              },
              child: const Text('Sync status'),
            ),
          );
      }
    }

    return Scaffold(
      body: Padding(padding: const EdgeInsets.all(14), child: content()),
    );
  }
}

class _SessionsTable extends StatefulWidget {
  const _SessionsTable();
  @override
  State<_SessionsTable> createState() => _SessionsTableState();
}

class _SessionsTableState extends State<_SessionsTable> {
  final source = _Sessions();
  @override
  void dispose() {
    source.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PaginatedDataTable(
    header: const Text('Session log'),
    rowsPerPage: 3,
    availableRowsPerPage: const [3],
    columnSpacing: 22,
    horizontalMargin: 16,
    showCheckboxColumn: false,
    columns: const [
      DataColumn(columnWidth: FixedColumnWidth(150), label: Text('Session')),
      DataColumn(columnWidth: FixedColumnWidth(90), label: Text('Length')),
      DataColumn(
        columnWidth: FixedColumnWidth(90),
        label: Text('Plays'),
        numeric: true,
      ),
    ],
    source: source,
  );
}

class _Sessions extends DataTableSource {
  static const records = [
    ('Deep focus', '25 min', 12),
    ('Morning mix', '40 min', 8),
    ('Quiet hour', '60 min', 5),
    ('Wind down', '20 min', 14),
  ];
  @override
  DataRow? getRow(int index) {
    if (index >= records.length) return null;
    final (name, length, plays) = records[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text(name)),
        DataCell(Text(length)),
        DataCell(Text('$plays')),
      ],
    );
  }

  @override
  int get rowCount => records.length;
  @override
  int get selectedRowCount => 0;
  @override
  bool get isRowCountApproximate => false;
}
