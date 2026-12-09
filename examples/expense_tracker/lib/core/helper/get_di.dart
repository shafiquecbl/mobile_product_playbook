import 'package:expense_tracker/imports.dart';
import 'package:expense_tracker/features/ledger/presentation/controller/ledger_controller.dart';

void registerLedger() {
  Get.lazyPut<LedgerController>(() => LedgerController(DateTime.now()));
}
