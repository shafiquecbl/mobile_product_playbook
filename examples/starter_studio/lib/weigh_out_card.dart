import 'package:soft_ui_flutter/material.dart';

import 'morning_slot.dart';

class WeighOutCard extends StatelessWidget {
  const WeighOutCard({super.key, required this.slot});
  final MorningSlot slot;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/starter.webp',
                    width: 60,
                    height: 64,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Country starter',
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        'Feed ratio  ${slot.ratio}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 14),
            Row(
              children: [
                for (final ingredient in [
                  ('Starter', slot.starterGrams),
                  ('Flour', slot.flourGrams),
                  ('Water', slot.waterGrams),
                ])
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ingredient.$1, style: theme.textTheme.bodySmall),
                        const SizedBox(height: 2),
                        Text(
                          '${ingredient.$2} g',
                          style: theme.textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total feed', style: theme.textTheme.bodyMedium),
                Text('${slot.totalGrams} g', style: theme.textTheme.titleSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
