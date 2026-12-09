import 'package:expense_tracker/imports.dart';
import 'package:intl/intl.dart';

import '../../data/model/expense.dart';
import '../view/detail_screen.dart';
import 'category_icon.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList(this.items, {super.key});
  final List<Expense> items;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final (index, item) in items.indexed) ...[
            if (index > 0) const Divider(indent: 72, endIndent: 16, height: 1),
            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => DetailScreen(item)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                child: Row(
                  children: [
                    CategoryIcon(item.category),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.merchant, style: text.titleSmall),
                          Text(
                            '${item.category.label.tr} · ${DateFormat.MMMd('en_US').format(item.date)}',
                            style: text.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * .34,
                      ),
                      child: Text(
                        Expense.money(item.cents),
                        style: text.titleSmall,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
