import '../../enum/spending_category.dart';
import '../expense.dart';

List<Expense> demoExpenses(DateTime today) {
  final previousEnd = DateTime(today.year, today.month, 0);
  return [
    for (final anchor in [today, previousEnd])
      for (final row in [
        ('Juniper Coffee', 850, SpendingCategory.dining, 0),
        ('Greenway Market', 9640, SpendingCategory.groceries, 1),
        ('City Rail', 1850, SpendingCategory.transport, 2),
        ('Paper & Pine', 4275, SpendingCategory.shopping, 3),
        ('Linden Kitchen', 5810, SpendingCategory.dining, 4),
        ('Greenway Market', 14360, SpendingCategory.groceries, 5),
        ('Northline Energy', 8250, SpendingCategory.bills, 6),
        ('Sunday Pantry', 6845, SpendingCategory.groceries, 7),
      ])
        Expense(
          merchant: row.$1,
          cents: row.$2 + (anchor == previousEnd ? 325 : 0),
          category: row.$3,
          date: DateTime(
            anchor.year,
            anchor.month,
            (anchor.day - row.$4).clamp(1, anchor.day),
          ),
        ),
  ];
}
