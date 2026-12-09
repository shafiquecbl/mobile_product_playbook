import 'package:expense_tracker/imports.dart';
import 'package:intl/intl.dart';

import '../../data/enum/spending_category.dart';
import '../../data/model/expense.dart';
import '../controller/ledger_controller.dart';

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  final form = GlobalKey<FormState>();
  final merchant = TextEditingController();
  final amount = TextEditingController();
  final amountFocus = FocusNode();
  SpendingCategory category = SpendingCategory.dining;
  late DateTime date;

  @override
  void initState() {
    super.initState();
    final month = Get.find<LedgerController>().month;
    final today = DateTime.now();
    date = today.year == month.year && today.month == month.month
        ? DateTime(today.year, today.month, today.day)
        : DateTime(month.year, month.month + 1, 0);
  }

  @override
  void dispose() {
    merchant.dispose();
    amount.dispose();
    amountFocus.dispose();
    super.dispose();
  }

  void save() {
    if (form.currentState?.validate() != true) return;
    Get.find<LedgerController>().add(
      Expense(
        merchant: merchant.text.trim(),
        cents: Expense.parseCents(amount.text)!,
        category: category,
        date: date,
      ),
    );
    Navigator.pop(context, true);
  }

  Future<void> pickDate() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100, 12, 31),
      builder: SoftSurfaceTheme.datePickerBuilder,
    );
    if (mounted && picked != null) setState(() => date = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Cancel'.tr,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Add expense'.tr),
      ),
      body: SafeArea(
        child: Form(
          key: form,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              TextFormField(
                controller: merchant,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => amountFocus.requestFocus(),
                decoration: InputDecoration(
                  labelText: 'Merchant'.tr,
                  prefixIcon: const Icon(Icons.storefront_outlined),
                ),
                validator: (raw) => raw == null || raw.trim().isEmpty
                    ? 'Enter a merchant name.'.tr
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: amount,
                focusNode: amountFocus,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => amountFocus.unfocus(),
                decoration: InputDecoration(
                  labelText: 'Amount (USD)'.tr,
                  prefixIcon: const Icon(Icons.attach_money),
                ),
                validator: (raw) => Expense.parseCents(raw ?? '') == null
                    ? 'Enter 0.01 or more, with up to 2 decimals.'.tr
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<SpendingCategory>(
                initialValue: category,
                decoration: InputDecoration(
                  labelText: 'Category'.tr,
                  prefixIcon: const Icon(Icons.category_outlined),
                ),
                items: [
                  for (final item in SpendingCategory.values)
                    DropdownMenuItem(value: item, child: Text(item.label.tr)),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => category = value);
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: pickDate,
                borderRadius: BorderRadius.circular(16),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Date'.tr,
                    prefixIcon: const Icon(Icons.calendar_today_outlined),
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                  child: Text(DateFormat.yMMMMd('en_US').format(date)),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: save, child: Text('Save expense'.tr)),
            ],
          ),
        ),
      ),
    );
  }
}
