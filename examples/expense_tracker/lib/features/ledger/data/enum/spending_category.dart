import 'package:expense_tracker/imports.dart';

enum SpendingCategory {
  groceries('Groceries', Icons.shopping_basket_outlined),
  dining('Dining', Icons.local_cafe_outlined),
  shopping('Shopping', Icons.shopping_bag_outlined),
  transport('Transport', Icons.directions_transit_outlined),
  bills('Bills', Icons.receipt_long_outlined);

  const SpendingCategory(this.label, this.icon);
  final String label;
  final IconData icon;

  (Color, Color) colors(ColorScheme scheme) => switch (this) {
    SpendingCategory.groceries => (
      scheme.primaryContainer,
      scheme.onPrimaryContainer,
    ),
    SpendingCategory.dining => (
      scheme.tertiaryContainer,
      scheme.onTertiaryContainer,
    ),
    SpendingCategory.shopping => (
      scheme.secondaryContainer,
      scheme.onSecondaryContainer,
    ),
    SpendingCategory.transport => (
      scheme.surfaceContainerHighest,
      scheme.onSurface,
    ),
    SpendingCategory.bills => (scheme.surfaceContainerHigh, scheme.onSurface),
  };
}
