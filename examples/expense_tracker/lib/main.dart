import 'package:expense_tracker/imports.dart';

import 'core/helper/get_di.dart';
import 'features/ledger/presentation/view/ledger_screen.dart';

void main() {
  registerLedger();
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = ThemeSettings(preset: ThemePreset.softSurface, radius: 16);
    return MaterialApp(
      title: 'Pocket Ledger',
      debugShowCheckedModeBanner: false,
      theme: SoftSurfaceTheme.light(settings: settings),
      darkTheme: SoftSurfaceTheme.dark(settings: settings),
      home: const LedgerScreen(),
    );
  }
}
