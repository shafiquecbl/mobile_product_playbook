import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'review_section.dart';
import 'catalogue_page.dart';
import 'button_family_samples.dart';
import 'widget_sample.dart';
import 'menu_option_face.dart';

class MaterialControlSamples extends StatefulWidget {
  const MaterialControlSamples({
    super.key,
    required this.anchors,
    required this.showInfo,
    required this.resetName,
    required this.editName,
  });
  final Map<String, GlobalKey> anchors;
  final VoidCallback showInfo, resetName, editName;

  @override
  State<MaterialControlSamples> createState() => _MaterialControlSamplesState();
}

class _MaterialControlSamplesState extends State<MaterialControlSamples> {
  String mode = 'Scientific';
  bool bookmarked = false;
  bool steps = true;
  bool hints = false;
  bool reminders = true;
  bool history = false;
  static const info = Icon(Icons.info_outline);
  Timer? loading;

  @override
  void dispose() {
    loading?.cancel();
    super.dispose();
  }

  void previewLoading() {
    setState(
      () => loading = Timer(const Duration(milliseconds: 1400), () {
        setState(() => loading = null);
      }),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      ReviewSection(
        'Pills',
        key: widget.anchors['Pills'],
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WidgetSample(
              'ChoiceChip',
              specimens
                  .firstWhere((s) => s.name == 'ChoiceChip')
                  .build(context),
            ),
            WidgetSample(
              'PopupMenuButton<String>',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: PopupMenuButton<String>(
                  clipBehavior: ThemeGeometry.of(context).radius == null
                      ? Clip.none
                      : Clip.antiAlias,
                  tooltip: 'Calculator mode',
                  initialValue: mode,
                  onSelected: (next) => setState(() => mode = next),
                  itemBuilder: (context) => [
                    for (final value in ['Basic', 'Scientific'])
                      selectionPopupItem(
                        context,
                        value: value,
                        current: mode,
                        label: value,
                      ),
                  ],
                  borderRadius: ThemeGeometry.of(context)
                      .borderRadiusOr(BorderRadius.circular(32)),
                  offset: const Offset(0, 4),
                  constraints: const BoxConstraints(minWidth: 160),
                  child: Ink(
                    decoration: ShapeDecoration(
                      shape: ThemeGeometry.of(context)
                          .shapeOr(const StadiumBorder()),
                      color: Theme.of(context).cardColor,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: 160,
                        minHeight: 48,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(mode),
                            Icon(
                              Icons.expand_more_rounded,
                              size: 20,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      ReviewSection(
        'Chips',
        key: widget.anchors['Chips'],
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final name in [
              'Chip',
              'FilterChip',
              'InputChip',
              'ActionChip',
              'RawChip',
            ])
              WidgetSample(
                name,
                specimens.firstWhere((s) => s.name == name).build(context),
              ),
          ],
        ),
      ),
      ReviewSection(
        'Action buttons',
        key: widget.anchors['Action buttons'],
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WidgetSample(
              'ElevatedButton',
              ElevatedButton(
                onPressed: widget.showInfo,
                child: const Text('View details'),
              ),
            ),
            WidgetSample(
              'ElevatedButton.icon',
              ElevatedButton.icon(
                iconAlignment: IconAlignment.end,
                icon: loading == null
                    ? const Icon(Icons.arrow_forward)
                    : const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                label: Text(
                  loading == null ? 'Try loading' : 'Loading preview',
                ),
                onPressed: loading == null ? previewLoading : null,
              ),
            ),
            WidgetSample(
              'FilledButton',
              FilledButton(
                onPressed: widget.showInfo,
                child: const Text('View set details'),
              ),
            ),
            WidgetSample(
              'FilledButton.icon',
              FilledButton.icon(
                onPressed: widget.showInfo,
                icon: info,
                label: const Text('View details'),
              ),
            ),
            WidgetSample(
              'FilledButton.tonal',
              FilledButton.tonal(
                onPressed: widget.showInfo,
                child: const Text('View details'),
              ),
            ),
            WidgetSample(
              'FilledButton.tonalIcon',
              FilledButton.tonalIcon(
                onPressed: widget.showInfo,
                icon: info,
                label: const Text('View details'),
              ),
            ),
            WidgetSample(
              'OutlinedButton',
              OutlinedButton(
                onPressed: widget.resetName,
                child: const Text('Reset name'),
              ),
            ),
            WidgetSample(
              'OutlinedButton.icon',
              OutlinedButton.icon(
                label: const Text('Reset set name'),
                icon: const Icon(Icons.restart_alt),
                onPressed: widget.resetName,
              ),
            ),
            const WidgetSample(
              'ElevatedButton · disabled',
              ElevatedButton(onPressed: null, child: Text('Disabled')),
            ),
            WidgetSample(
              'TextButton',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: widget.showInfo,
                  child: const Text('About this set'),
                ),
              ),
            ),
            WidgetSample(
              'TextButton.icon',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: widget.showInfo,
                  icon: info,
                  label: const Text('View details'),
                ),
              ),
            ),
          ],
        ),
      ),
      ReviewSection(
        'Icon buttons',
        key: widget.anchors['Icon buttons'],
        Column(
          children: [
            WidgetSample(
              'IconButton',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton(
                  style: AppMaterialTheme.plainIconButtonStyle(
                    AlignmentDirectional.centerStart,
                  ),
                  onPressed: widget.showInfo,
                  tooltip: 'View details',
                  icon: info,
                ),
              ),
            ),
            WidgetSample(
              'IconButton.filled',
              Wrap(
                spacing: 8,
                children: [
                  IconButton.filled(
                    tooltip: 'Edit set name',
                    onPressed: widget.editName,
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton.filled(
                    tooltip: 'Set information',
                    onPressed: widget.showInfo,
                    icon: const Icon(Icons.info_outline),
                  ),
                  const IconButton.filled(
                    tooltip: 'History unavailable',
                    onPressed: null,
                    icon: Icon(Icons.history),
                  ),
                ],
              ),
            ),
            WidgetSample(
              'IconButton.filledTonal',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton.filledTonal(
                  onPressed: widget.showInfo,
                  tooltip: 'Show details',
                  icon: info,
                ),
              ),
            ),
            WidgetSample(
              'IconButton.outlined',
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton.outlined(
                  onPressed: () => setState(() => bookmarked = !bookmarked),
                  tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark',
                  isSelected: bookmarked,
                  icon: const Icon(Icons.bookmark_border),
                  selectedIcon: const Icon(Icons.bookmark),
                ),
              ),
            ),
          ],
        ),
      ),
      ButtonFamilySamples(anchors: widget.anchors, showInfo: widget.showInfo),
      ReviewSection(
        'CheckboxListTile',
        key: widget.anchors['Other controls'],
        WidgetSample(
          'Checkbox',
          Card(
            child: Column(
              children: [
                CheckboxListTile(
                  title: const Text('Include steps'),
                  value: steps,
                  onChanged: (next) => setState(() => steps = next ?? false),
                ),
                const Divider(indent: 16, endIndent: 16),
                CheckboxListTile(
                  title: const Text('Include hints'),
                  value: hints,
                  onChanged: (next) => setState(() => hints = next ?? false),
                ),
              ],
            ),
          ),
        ),
      ),
      ReviewSection(
        'SwitchListTile',
        WidgetSample(
          'Switch',
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Study reminders'),
                  value: reminders,
                  onChanged: (next) => setState(() => reminders = next),
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  title: const Text('Save to history'),
                  value: history,
                  onChanged: (next) => setState(() => history = next),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
