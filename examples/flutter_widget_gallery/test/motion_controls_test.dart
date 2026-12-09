import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/hold_controls.dart';
import 'package:flutter_widget_gallery/motion/selection_demo.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  testWidgets(
    'Early release cancels, full hold unlocks once and can be reset',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: const HoldControls())),
      );
      final target = find.text('Hold to unlock');
      final first = await tester.startGesture(tester.getCenter(target));
      await tester.pump(const Duration(milliseconds: 150));
      await first.up();
      await tester.pumpAndSettle();
      expect(target, findsOneWidget);
      final second = await tester.startGesture(tester.getCenter(target));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pump(const Duration(milliseconds: 850));
      await second.up();
      await tester.pumpAndSettle();
      expect(find.text('Lock again'), findsOneWidget);
      await tester.tap(find.text('Lock again'));
      await tester.pumpAndSettle();
      expect(target, findsOneWidget);
    },
  );

  testWidgets('Stepper repeats until release and respects its upper limit', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: HoldControls())),
    );
    final increase = find.byTooltip('Increase quantity');
    await tester.tap(increase);
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    final gesture = await tester.startGesture(tester.getCenter(increase));
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pump(const Duration(milliseconds: 360));
    await gesture.up();
    await tester.pumpAndSettle();
    final firstValue = tester
        .widgetList<Text>(find.byType(Text))
        .map((w) => int.tryParse(w.data ?? ''))
        .nonNulls
        .single;
    expect(firstValue, greaterThan(3));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('$firstValue'), findsOneWidget);
    final hold = await tester.startGesture(tester.getCenter(increase));
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pump(const Duration(seconds: 3));
    await hold.up();
    await tester.pumpAndSettle();
    expect(find.text('20'), findsOneWidget);
  });

  testWidgets('Latest selected plan wins and its notes can be hidden', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppMaterialTheme.dark(),
        home: const Scaffold(body: SelectionDemo()),
      ),
    );
    await tester.tap(find.text('Tomorrow'));
    await tester.pump(const Duration(milliseconds: 30));
    await tester.tap(find.text('Weekend'));
    await tester.pumpAndSettle();
    expect(find.text('Garden circuit'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Start at the greenhouse entrance.'), findsNothing);
  });
}
