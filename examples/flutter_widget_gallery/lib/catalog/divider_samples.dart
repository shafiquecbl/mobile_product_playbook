import 'package:material_ui/material_ui.dart';

import '../widget_sample.dart';

Widget horizontalDividers(BuildContext context) {
  final theme = Theme.of(context);
  final muted = theme.textTheme.bodyMedium?.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
  );
  Widget detail(String label, String value) => Row(
    children: [
      Expanded(child: Text(label, style: muted)),
      Expanded(child: Text(value, textAlign: TextAlign.end)),
    ],
  );
  Widget entry(IconData icon, String title) => Row(
    children: [
      SizedBox(
        width: 40,
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Icon(icon, size: 20),
        ),
      ),
      Expanded(child: Text(title)),
    ],
  );
  return Column(
    children: [
      WidgetSample(
        'Divider',
        Column(
          children: [
            detail('Study set', 'Algebra basics'),
            const Divider(height: 24),
            detail('Last reviewed', 'Today'),
          ],
        ),
      ),
      const SizedBox(height: 8),
      WidgetSample(
        'Divider · inset',
        Column(
          children: [
            entry(Icons.menu_book_outlined, 'Lesson notes'),
            const Divider(height: 24, indent: 40),
            entry(Icons.layers_outlined, 'Practice sets'),
          ],
        ),
      ),
    ],
  );
}

Widget verticalDivider(BuildContext context) {
  final theme = Theme.of(context);
  Widget metric(String value, String label) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: theme.textTheme.titleLarge),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
  return WidgetSample(
    'VerticalDivider',
    IntrinsicHeight(
      child: Row(
        children: [
          metric('12', 'Lessons'),
          const VerticalDivider(width: 32, indent: 3, endIndent: 3),
          metric('48', 'Flashcards'),
        ],
      ),
    ),
  );
}
