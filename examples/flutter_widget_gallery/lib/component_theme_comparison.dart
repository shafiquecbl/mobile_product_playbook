import 'package:material_ui/material_ui.dart';

/// Only the CardTheme changes. Content and surrounding app tokens stay shared.
class ComponentThemeComparison extends StatelessWidget {
  const ComponentThemeComparison({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final custom = theme.cardTheme.copyWith(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.secondary),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        for (final (name, cardTheme) in [
          ('Package theme', theme.cardTheme),
          ('Flutter default', const CardThemeData()),
          ('Custom override', custom),
        ]) ...[
          Text(name, style: theme.textTheme.labelLarge),
          CardTheme(
            data: cardTheme,
            child: const Card(
              child: ListTile(
                leading: Icon(Icons.book_outlined),
                title: Text('Reading list'),
                trailing: Text('12'),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
