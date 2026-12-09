import 'package:expense_tracker/imports.dart';
import 'package:intl/intl.dart';

import '../controller/ledger_controller.dart';
import '../widgets/budget_card.dart';
import '../widgets/expense_list.dart';
import 'breakdown_view.dart';
import 'entry_screen.dart';
import 'history_view.dart';

class LedgerScreen extends StatefulWidget {
  const LedgerScreen({super.key});
  @override
  State<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends State<LedgerScreen> {
  int tab = 0;

  Future<void> addExpense() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const EntryScreen()),
    );
    if (mounted && saved == true) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Expense saved'.tr)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GetBuilder<LedgerController>(
      builder: (ledger) {
        final labels = ['Overview'.tr, 'History'.tr, 'Breakdown'.tr];
        final body = switch (tab) {
          0 => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BudgetCard(ledger.total),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: addExpense,
                icon: const Icon(Icons.add),
                label: Text('Add expense'.tr),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recent purchases'.tr,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() => tab = 1),
                    child: Text('View all'.tr),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              ExpenseList(ledger.expenses.take(3).toList()),
            ],
          ),
          1 => HistoryView(key: ValueKey(ledger.month)),
          _ => BreakdownView(rows: ledger.breakdown, total: ledger.total),
        };
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: ListView(
                  key: PageStorageKey(tab),
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      children: [
                        Text(
                          labels[tab],
                          style: theme.textTheme.headlineMedium,
                        ),
                        PopupMenuButton<DateTime>(
                          tooltip: 'Select month'.tr,
                          initialValue: ledger.month,
                          onSelected: ledger.selectMonth,
                          itemBuilder: (_) => [
                            for (final month in ledger.months)
                              PopupMenuItem(
                                value: month,
                                child: Text(
                                  DateFormat.yMMMM('en_US').format(month),
                                ),
                              ),
                          ],
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.calendar_month_outlined,
                                  size: 17,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  DateFormat.yMMM('en_US').format(ledger.month),
                                  style: theme.textTheme.labelLarge,
                                ),
                                const Icon(Icons.keyboard_arrow_down, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    body,
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: tab,
            onDestinationSelected: (value) => setState(() => tab = value),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.dashboard_outlined),
                selectedIcon: const Icon(Icons.dashboard),
                label: labels[0],
              ),
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_outlined),
                selectedIcon: const Icon(Icons.receipt_long),
                label: labels[1],
              ),
              NavigationDestination(
                icon: const Icon(Icons.donut_large_outlined),
                selectedIcon: const Icon(Icons.donut_small),
                label: labels[2],
              ),
            ],
          ),
        );
      },
    );
  }
}
