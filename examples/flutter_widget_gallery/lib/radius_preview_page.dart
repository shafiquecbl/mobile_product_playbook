import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'menu_option_face.dart';

enum _Corners {
  original('Original', null),
  eight('8 dp', 8),
  four('4 dp', 4),
  square('Square', 0);

  const _Corners(this.label, this.radius);
  final String label;
  final double? radius;
}

enum _Brand {
  preset('Original', null),
  violet('Violet', Color(0xff7650ac)),
  teal('Teal', Color(0xff00695c));

  const _Brand(this.label, this.seed);
  final String label;
  final Color? seed;
}

class RadiusPreviewPage extends StatefulWidget {
  const RadiusPreviewPage({
    super.key,
    required this.settings,
    required this.onChanged,
    required this.onThemeChanged,
  });
  final ThemeSettings settings;
  final ValueChanged<ThemeSettings> onChanged;
  final ValueChanged<Brightness> onThemeChanged;

  @override
  State<RadiusPreviewPage> createState() => _RadiusPreviewPageState();
}

class _RadiusPreviewPageState extends State<RadiusPreviewPage> {
  bool reminders = true;
  bool saved = false;
  String order = 'Newest first';
  String listTitle = 'Reading list';
  final label = TextEditingController();
  final labelFocus = FocusNode();

  @override
  void dispose() {
    label.dispose();
    labelFocus.dispose();
    super.dispose();
  }

  void update({
    _Corners? corners,
    _Brand? brand,
    bool? pressFeedback,
    bool? useSystemFont,
    ThemeDensity? density,
  }) {
    final current = widget.settings;
    widget.onChanged(
      ThemeSettings(
        preset: current.preset,
        radius: corners == null ? current.radius : corners.radius,
        seedColor: brand == null ? current.seedColor : brand.seed,
        density: density ?? current.density,
        pressFeedback: pressFeedback ?? current.pressFeedback,
        lightScheme: current.lightScheme,
        darkScheme: current.darkScheme,
        textTheme: current.textTheme,
        fontFamily: switch (useSystemFont) {
          null => current.fontFamily,
          false => null,
          true => Typography.material2021(platform: Theme.of(context).platform).black.bodyMedium?.fontFamily,
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final geometry = ThemeGeometry.of(context);
    final current = widget.settings;
    final gap = geometry.sectionGap;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radius preview'),
        actions: [
          IconButton(
            tooltip: theme.brightness == Brightness.light
                ? 'Switch to dark mode'
                : 'Switch to light mode',
            onPressed: () => widget.onThemeChanged(theme.brightness),
            icon: Icon(
              theme.brightness == Brightness.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: EdgeInsets.all(gap),
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final corners in _Corners.values)
                      ChoiceChip(
                        label: Text(corners.label),
                        showCheckmark: false,
                        selected: corners.radius == current.radius,
                        onSelected: (_) => update(corners: corners),
                      ),
                  ],
                ),
                SizedBox(height: gap * 1.5),
                Text(listTitle, style: theme.textTheme.headlineMedium),
                SizedBox(height: geometry.contentGap),
                DefaultTabController(
                  length: 2,
                  child: TabBar(
                    tabs: const [
                      Tab(text: 'To read'),
                      Tab(text: 'Saved'),
                    ],
                    onTap: (tab) => setState(() => saved = tab == 1),
                  ),
                ),
                SizedBox(height: gap),
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(gap),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                saved
                                    ? 'Saved lessons'
                                    : order == 'Newest first'
                                    ? 'Algebra essentials'
                                    : 'Working with fractions',
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                saved ? '2 lessons' : '3 lessons',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          tooltip: 'Sort lessons',
                          clipBehavior: Clip.antiAlias,
                          style: AppMaterialTheme.cardIconButtonStyle(context),
                          icon: const Icon(Icons.sort_rounded),
                          onSelected: (value) => setState(() => order = value),
                          itemBuilder: (context) => [
                            for (final value in [
                              'Newest first',
                              'Oldest first',
                            ])
                              selectionPopupItem<String>(
                                context,
                                value: value,
                                current: order,
                                label: value,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: geometry.contentGap),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Study reminders'),
                  value: reminders,
                  onChanged: (value) => setState(() => reminders = value!),
                ),
                SizedBox(height: geometry.contentGap),
                TextField(
                  controller: label,
                  focusNode: labelFocus,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: 'List name',
                    errorText: label.text.trim().isEmpty
                        ? 'Enter a list name'
                        : null,
                  ),
                ),
                SizedBox(height: gap),
                FilledButton.icon(
                  onPressed: () {
                    if (label.text.trim().isEmpty) {
                      labelFocus.requestFocus();
                      return;
                    }
                    setState(() => listTitle = label.text.trim());
                    labelFocus.unfocus();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Saved ${label.text.trim()}')),
                    );
                  },
                  icon: const Icon(Icons.bookmark_add_outlined),
                  label: const Text('Save list'),
                ),
                SizedBox(height: gap),
                ExpansionTile(
                  title: const Text('Theme settings'),
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final brand in _Brand.values)
                          ChoiceChip(
                            label: Text(brand.label),
                            selected: brand.seed == current.seedColor,
                            onSelected: (_) => update(brand: brand),
                          ),
                      ],
                    ),
                    SwitchListTile(
                      title: const Text('System font'),
                      value: current.fontFamily != null,
                      onChanged: (value) => update(useSystemFont: value),
                    ),
                    SwitchListTile(
                      title: const Text('Press feedback'),
                      value: current.pressFeedback,
                      onChanged: (value) => update(pressFeedback: value),
                    ),
                    SwitchListTile(
                      title: const Text('Compact spacing'),
                      value: current.density == ThemeDensity.compact,
                      onChanged: (v) => update(
                        density: v
                            ? ThemeDensity.compact
                            : ThemeDensity.comfortable,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
