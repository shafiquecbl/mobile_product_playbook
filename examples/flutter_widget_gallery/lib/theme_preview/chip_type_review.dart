import 'package:soft_ui_flutter/material.dart';

import '../sample_value.dart';
import 'control_type_review.dart';

/// Compares a component-level label change while keeping all controls in sync.
class ChipTypeReview extends StatelessWidget {
  const ChipTypeReview({super.key, required this.onThemeChanged});

  static const route = '/typography/chips';
  final ValueChanged<Brightness> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chip = ChipTheme.of(context);
    final label = chip.labelStyle ?? theme.textTheme.labelLarge!;
    final dark = theme.brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chip typography'),
        actions: [
          IconButton(
            tooltip: dark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: () => onThemeChanged(theme.brightness),
            icon: Icon(
              dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SampleValue(
              'Active',
              (_, stage, selectStage) => SampleValue(
                false,
                (_, assigned, selectAssigned) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final approved in [false, true]) ...[
                        Text(
                          approved ? 'Approved · 14 sp' : 'Previous · 16 sp',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        ChipTheme(
                          data: approved
                              ? chip
                              : chip.copyWith(
                                  labelStyle: label.copyWith(fontSize: 16),
                                ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Task status',
                                style: theme.textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  for (final status in [
                                    'To do',
                                    'Active',
                                    'Review',
                                  ])
                                    ChoiceChip(
                                      label: Text(status),
                                      selected: stage == status,
                                      onSelected: (_) => selectStage(status),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Assignment',
                                style: theme.textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 6),
                              FilterChip(
                                label: const Text('Assigned to my team'),
                                selected: assigned,
                                onSelected: selectAssigned,
                              ),
                            ],
                          ),
                        ),
                        if (!approved) const Divider(height: 48),
                      ],
                      TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          ControlTypeReview.route,
                        ),
                        child: const Text('Review other controls'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
