import 'package:expense_tracker/imports.dart';

import '../../data/enum/spending_category.dart';

class CategoryIcon extends StatelessWidget {
  const CategoryIcon(this.category, {super.key});
  final SpendingCategory category;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = category.colors(
      Theme.of(context).colorScheme,
    );
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(category.icon, color: foreground, size: 21),
    );
  }
}
