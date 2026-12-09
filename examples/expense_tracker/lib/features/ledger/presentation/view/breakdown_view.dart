import 'package:expense_tracker/imports.dart';

import '../../data/model/expense.dart';
import '../../data/enum/spending_category.dart';
import '../widgets/category_icon.dart';

class BreakdownView extends StatelessWidget {
  const BreakdownView({required this.rows, required this.total, super.key});
  final int total;
  final List<MapEntry<SpendingCategory, int>> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Total spending'.tr, style: theme.textTheme.titleSmall),
        Text(Expense.money(total), style: theme.textTheme.displaySmall),
        const SizedBox(height: 22),
        Text('By category'.tr, style: theme.textTheme.titleLarge),
        const SizedBox(height: 10),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                for (final (index, entry) in rows.indexed) ...[
                  if (index > 0) const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        CategoryIcon(entry.key),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                spacing: 8,
                                children: [
                                  Text(
                                    entry.key.label.tr,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  Text(
                                    Expense.money(entry.value),
                                    style: theme.textTheme.titleSmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 7),
                              LinearProgressIndicator(
                                value: entry.value / total,
                                minHeight: 5,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${(entry.value * 100 / total).round()}% of spending',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
