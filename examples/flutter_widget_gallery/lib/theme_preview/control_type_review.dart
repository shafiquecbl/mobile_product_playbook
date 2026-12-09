import 'package:soft_ui_flutter/material.dart';

import '../widget_sample.dart';
import 'controls.dart';
import 'feedback.dart';

/// Reuses the grouped gallery's interactive specimens at both label sizes.
class ControlTypeReview extends StatelessWidget {
  const ControlTypeReview({super.key, required this.onThemeChanged});
  static const route = '/typography/controls';
  final ValueChanged<Brightness> onThemeChanged;

  static const groups = {
    'Selection': ['SegmentedButton'],
    'Menus': ['MenuItemButton', 'MenuAnchor', 'SubmenuButton'],
    'Editing': ['TextSelectionToolbar · TextSelectionToolbarTextButton'],
    'Chips': ['Chip', 'InputChip', 'ActionChip', 'RawChip'],
  };

  ThemeData _previousTheme(ThemeData theme, String group) {
    final label = theme.textTheme.labelLarge!;
    final style = WidgetStatePropertyAll(label);
    return switch (group) {
      'Selection' => theme.copyWith(
        segmentedButtonTheme: theme.segmentedButtonTheme.copyWith(
          style: (theme.segmentedButtonTheme.style ?? const ButtonStyle())
              .copyWith(textStyle: style),
        ),
      ),
      'Menus' => theme.copyWith(
        menuButtonTheme: MenuButtonThemeData(
          style: (theme.menuButtonTheme.style ?? const ButtonStyle()).copyWith(
            textStyle: style,
          ),
        ),
      ),
      'Editing' => theme.copyWith(
        textTheme: theme.textTheme.copyWith(
          titleSmall: theme.textTheme.titleSmall?.copyWith(
            fontSize: label.fontSize,
          ),
        ),
      ),
      _ => theme.copyWith(
        chipTheme: theme.chipTheme.copyWith(
          labelStyle: (theme.chipTheme.labelStyle ?? label).copyWith(
            fontSize: label.fontSize,
          ),
        ),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final samples = <String, WidgetSample>{
      for (final section in [...controlGroups.values, ...feedbackGroups.values])
        for (final sample in section) sample.constructor: sample,
    };
    return DefaultTabController(
      length: groups.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Control typography'),
          actions: [
            IconButton(
              tooltip: dark ? 'Switch to light mode' : 'Switch to dark mode',
              icon: Icon(
                dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              ),
              onPressed: () => onThemeChanged(theme.brightness),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final name in groups.keys) Tab(text: name)],
          ),
        ),
        body: SafeArea(
          top: false,
          child: TabBarView(
            children: [
              for (final group in groups.entries)
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      key: PageStorageKey(group.key),
                      children: [
                        for (final name in group.value) ...[
                          Text(
                            name.split(' · ').first,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          for (final approved in [false, true]) ...[
                            Text(
                              approved
                                  ? 'Approved · 14 sp'
                                  : 'Previous · 16 sp',
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 6),
                            Theme(
                              data: approved
                                  ? theme
                                  : _previousTheme(theme, group.key),
                              child: samples[name]!.child,
                            ),
                            const SizedBox(height: 14),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
