import 'package:intl/intl.dart';

import '../enum/spending_category.dart';

class Expense {
  const Expense({
    required this.merchant,
    required this.cents,
    required this.category,
    required this.date,
  });

  final String merchant;
  final int cents;
  final SpendingCategory category;
  final DateTime date;

  static final _currency = NumberFormat.currency(locale: 'en_US', symbol: r'$');
  static String money(int cents) => _currency.format(cents / 100);

  static int? parseCents(String raw) {
    final value = raw.trim();
    if (!RegExp(r'^\d{1,9}(\.\d{1,2})?$').hasMatch(value)) return null;
    final parts = value.split('.');
    final cents =
        int.parse(parts[0]) * 100 +
        (parts.length == 2 ? int.parse(parts[1].padRight(2, '0')) : 0);
    return cents > 0 ? cents : null;
  }
}
