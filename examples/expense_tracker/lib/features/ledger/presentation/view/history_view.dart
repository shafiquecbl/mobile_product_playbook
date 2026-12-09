import 'package:expense_tracker/imports.dart';

import '../../data/enum/spending_category.dart';
import '../controller/ledger_controller.dart';
import '../widgets/expense_list.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});
  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  final search = TextEditingController();
  SpendingCategory? category;

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = search.text.trim().toLowerCase();
    final items = Get.find<LedgerController>().expenses
        .where(
          (expense) =>
              (category == null || expense.category == category) &&
              expense.merchant.toLowerCase().contains(query),
        )
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: search,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => FocusScope.of(context).unfocus(),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: 'Search merchants'.tr,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: search.text.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search'.tr,
                    onPressed: () => setState(search.clear),
                    icon: const Icon(Icons.clear),
                  ),
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: PopupMenuButton<SpendingCategory?>(
            tooltip: 'Filter by category'.tr,
            onSelected: (value) => setState(() => category = value),
            itemBuilder: (_) => [
              // A non-null menu choice is needed to distinguish a reset from dismissal.
              for (final item in SpendingCategory.values)
                PopupMenuItem(value: item, child: Text(item.label.tr)),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.tune, size: 18),
                  const SizedBox(width: 8),
                  Text(category?.label.tr ?? 'All categories'.tr),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
        ),
        if (category != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => setState(() => category = null),
              child: Text('Clear category'.tr),
            ),
          ),
        const SizedBox(height: 8),
        if (items.isNotEmpty)
          ExpenseList(items)
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.search_off_outlined),
                  const SizedBox(height: 8),
                  Text(
                    'No matching purchases'.tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      search.clear();
                      category = null;
                    }),
                    child: Text('Clear filters'.tr),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
