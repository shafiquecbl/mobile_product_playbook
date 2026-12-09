import 'package:soft_ui_flutter/material.dart';

import 'component_styles.dart';

class ComponentStyleSheet extends StatelessWidget {
  const ComponentStyleSheet({super.key, required this.styles});
  final FolioStyles styles;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: styles,
    builder: (context, _) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Component styles',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text(
              'Preset follows your theme. Other choices stay when you switch themes.',
            ),
            const SizedBox(height: 16),
            for (final group in FolioGroup.values)
              PopupMenuButton<FolioFinish>(
                tooltip: '${group.label} style',
                initialValue: styles[group],
                onSelected: (value) => styles.choose(group, value),
                itemBuilder: (_) => [
                  for (final finish in group.choices)
                    PopupMenuItem(value: finish, child: Text(finish.label)),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          group.label,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Text(styles[group].label),
                      const SizedBox(width: 6),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: styles.hasOverrides ? styles.reset : null,
                    child: const Text('Reset styles'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
