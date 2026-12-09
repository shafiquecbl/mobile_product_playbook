import 'package:expense_tracker/imports.dart';
import 'package:intl/intl.dart';

import '../../data/model/expense.dart';
import '../widgets/category_icon.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen(this.expense, {super.key});
  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Expense details'.tr)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    CategoryIcon(expense.category),
                    const SizedBox(height: 16),
                    Text(
                      expense.merchant,
                      style: text.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      Expense.money(expense.cents),
                      style: text.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Category'.tr),
                      subtitle: Text(expense.category.label.tr),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Date'.tr),
                      subtitle: Text(
                        DateFormat.yMMMMd('en_US').format(expense.date),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
