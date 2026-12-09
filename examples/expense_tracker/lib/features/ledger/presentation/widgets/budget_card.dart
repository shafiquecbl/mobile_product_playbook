import 'package:expense_tracker/imports.dart';

import '../../data/model/expense.dart';
import '../controller/ledger_controller.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard(this.total, {super.key});
  final int total;

  @override
  Widget build(BuildContext context) {
    const budget = LedgerController.budget;
    final remaining = budget - total;
    final ratio = total / budget;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final ink = scheme.onPrimary;
    return Card(
      color: scheme.primary,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 20,
                  color: ink,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Monthly spending'.tr,
                    style: text.titleSmall?.copyWith(color: ink),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              Expense.money(total),
              style: text.displaySmall?.copyWith(
                color: ink,
                fontWeight: FontWeight.w600,
                letterSpacing: -1.5,
              ),
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: ratio.clamp(0.0, 1.0),
              semanticsLabel: 'Monthly budget used'.tr,
              semanticsValue: '${(ratio * 100).round()}%',
              minHeight: 6,
              borderRadius: BorderRadius.circular(6),
              color: ink,
              backgroundColor: ink.withValues(alpha: .26),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in [
                  ('Monthly budget'.tr, Expense.money(budget)),
                  (
                    remaining < 0 ? 'Over budget'.tr : 'Remaining'.tr,
                    Expense.money(remaining.abs()),
                  ),
                ])
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.$1,
                          style: text.bodySmall?.copyWith(color: ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.$2,
                          style: text.titleMedium?.copyWith(color: ink),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
