import 'package:expense_tracker/features/ledger/presentation/controller/ledger_controller.dart';
import 'package:expense_tracker/imports.dart';
import 'package:expense_tracker/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart' as getx;

void main() {
  Future<void> launch(WidgetTester tester) async {
    getx.Get.reset();
    Get.lazyPut<LedgerController>(
      () => LedgerController(DateTime(2026, 12, 8)),
    );
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const ExpenseTrackerApp());
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Correct invalid amount, save, find, inspect and reconcile spending',
    (tester) async {
      await launch(tester);
      expect(find.text(r'$518.80'), findsOneWidget);
      await tap(tester, find.text('Add expense'));
      await tester.enterText(find.byType(EditableText).at(0), 'Test Café');
      await tester.enterText(find.byType(EditableText).at(1), '0');
      await tap(tester, find.text('Save expense'));
      expect(
        find.text('Enter 0.01 or more, with up to 2 decimals.'),
        findsOneWidget,
      );
      await tester.enterText(find.byType(EditableText).at(1), '12.50');
      await tap(tester, find.text('Save expense'));
      expect(find.text(r'$531.30'), findsOneWidget);
      await tap(tester, find.text('History'));
      await tester.enterText(find.byType(EditableText), 'café');
      await tester.pumpAndSettle();
      await tap(tester, find.text('Test Café'));
      expect(find.text('Expense details'), findsOneWidget);
      expect(find.text(r'$12.50'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'missing merchant');
      await tester.pumpAndSettle();
      expect(find.text('No matching purchases'), findsOneWidget);
      await tap(tester, find.text('Clear filters'));
      await tap(tester, find.text('All categories'));
      await tap(tester, find.text('Dining').last);
      expect(find.text('Greenway Market'), findsNothing);
      expect(find.text('Test Café'), findsOneWidget);
      await tap(tester, find.text('Breakdown'));
      expect(find.text(r'$531.30'), findsOneWidget);
      expect(find.text(r'$79.10'), findsOneWidget);
      expect(find.text(r'$308.45'), findsOneWidget);
    },
  );

  testWidgets('Month switch and cancelled entry preserve the other ledger', (
    tester,
  ) async {
    await launch(tester);
    await tap(tester, find.text('Dec 2026'));
    await tap(tester, find.text('November 2026'));
    expect(find.text(r'$544.80'), findsOneWidget);
    await tap(tester, find.text('Add expense'));
    await tester.enterText(find.byType(EditableText).at(0), 'Cancelled');
    await tap(tester, find.byTooltip('Cancel'));
    expect(find.text(r'$544.80'), findsOneWidget);
    expect(find.text('Cancelled'), findsNothing);
    await tap(tester, find.text('Nov 2026'));
    await tap(tester, find.text('December 2026'));
    expect(find.text(r'$518.80'), findsOneWidget);
  });

  testWidgets('Backdated shopping expense updates only its purchase month', (
    tester,
  ) async {
    await launch(tester);
    await tap(tester, find.text('Add expense'));
    await tester.enterText(
      find.byType(EditableText).at(0),
      'Backdated purchase',
    );
    await tester.enterText(find.byType(EditableText).at(1), '1.00');
    await tap(tester, find.text('Dining'));
    await tap(tester, find.text('Shopping').last);
    await tap(tester, find.text('Date'));
    await tap(tester, find.byTooltip('Previous month'));
    await tap(tester, find.text('15'));
    await tap(tester, find.text('OK'));
    await tap(tester, find.text('Save expense'));
    expect(find.text('Nov 2026'), findsOneWidget);
    expect(find.text(r'$545.80'), findsOneWidget);
    await tap(tester, find.text('Breakdown'));
    expect(find.text(r'$47.00'), findsOneWidget);
    await tap(tester, find.text('Nov 2026'));
    await tap(tester, find.text('December 2026'));
    expect(find.text(r'$518.80'), findsOneWidget);
    expect(find.text(r'$42.75'), findsOneWidget);
  });
}
