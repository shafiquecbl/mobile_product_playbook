import 'package:expense_tracker/imports.dart';

import '../../data/enum/spending_category.dart';
import '../../data/model/expense.dart';
import '../../data/model/dummy/dummy_expenses.dart';

class LedgerController extends GetxController implements GetxService {
  LedgerController(DateTime today)
    : month = DateTime(today.year, today.month),
      _entries = demoExpenses(today);

  final List<Expense> _entries;
  static const budget = 80000;
  DateTime month;

  List<DateTime> get months => {
    for (final entry in _entries) DateTime(entry.date.year, entry.date.month),
  }.toList()..sort((a, b) => b.compareTo(a));

  List<Expense> get expenses =>
      ([
            for (final (index, entry) in _entries.indexed)
              if (entry.date.year == month.year &&
                  entry.date.month == month.month)
                (index, entry),
          ]..sort((a, b) {
            final order = b.$2.date.compareTo(a.$2.date);
            return order == 0 ? a.$1.compareTo(b.$1) : order;
          }))
          .map((item) => item.$2)
          .toList();

  int get total => expenses.fold(0, (total, item) => total + item.cents);

  List<MapEntry<SpendingCategory, int>> get breakdown {
    final totals = <SpendingCategory, int>{};
    for (final item in expenses) {
      totals.update(
        item.category,
        (value) => value + item.cents,
        ifAbsent: () => item.cents,
      );
    }
    return totals.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  void selectMonth(DateTime value) {
    month = DateTime(value.year, value.month);
    update();
  }

  void add(Expense entry) {
    _entries.insert(0, entry);
    selectMonth(entry.date);
  }
}
