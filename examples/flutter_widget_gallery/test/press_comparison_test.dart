import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/press_comparison_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'Only the subtle sample compresses and native taps still commit once',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: PressComparisonPage(onThemeChanged: (_) {})),
      );
      final buttons = find.widgetWithText(FilledButton, 'Save');
      final sample = buttons.last;
      final scale = find
          .ancestor(of: sample, matching: find.byType(Transform))
          .first;
      double currentScale() =>
          tester.widget<Transform>(scale).transform.entry(0, 0);

      final originalButton = tester.widget<FilledButton>(buttons.first);
      await tester.tap(buttons.first);
      await tester.pumpAndSettle();
      expect(find.text('Completed taps · 1'), findsOneWidget);
      expect(tester.widget<FilledButton>(buttons.first), same(originalButton));

      final down = await tester.startGesture(tester.getCenter(sample));
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pumpAndSettle();
      expect(currentScale(), closeTo(.98, .001));
      await down.moveBy(const Offset(0, 90));
      await down.up();
      await tester.pumpAndSettle();
      expect(currentScale(), 1.0);
      expect(find.text('Completed taps · 1'), findsOneWidget);

      await tester.tap(sample);
      await tester.tap(sample);
      await tester.pumpAndSettle();
      expect(find.text('Completed taps · 3'), findsOneWidget);
    },
  );

  testWidgets(
    'Filled icon samples keep their size and only the pressed sample scales',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: PressComparisonPage(onThemeChanged: (_) {})),
      );
      final icons = find.widgetWithIcon(IconButton, Icons.add);
      final basic = icons.first;
      final subtle = icons.last;
      expect(tester.getSize(basic), tester.getSize(subtle));
      final hitBox = tester.getRect(subtle);
      final scale = find
          .ancestor(of: subtle, matching: find.byType(Transform))
          .first;
      double currentScale() =>
          tester.widget<Transform>(scale).transform.entry(0, 0);

      final left = await tester.startGesture(tester.getCenter(basic));
      // Sample during an ordinary press, before the native long-press tooltip.
      await tester.pump(const Duration(milliseconds: 120));
      expect(currentScale(), 1);
      await left.up();
      await tester.pumpAndSettle();

      final right = await tester.startGesture(hitBox.center);
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 90));
      expect(
        tester.widget<IconButton>(subtle).statesController!.value,
        contains(WidgetState.pressed),
      );
      expect(currentScale(), closeTo(.98, .001));
      expect(tester.widget<Transform>(scale).transformHitTests, isFalse);
      await right.cancel();
      await tester.pumpAndSettle();
      expect(currentScale(), 1);
      expect(tester.getRect(subtle), hitBox);
      expect(find.text('Completed taps · 1'), findsOneWidget);
      await tester.tap(subtle);
      await tester.pumpAndSettle();
      expect(find.text('Completed taps · 2'), findsOneWidget);
    },
  );

  testWidgets('Reduced motion keeps both buttons usable without scaling', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: PressComparisonPage(onThemeChanged: (_) {}),
        ),
      ),
    );
    final sample = find.widgetWithText(FilledButton, 'Save').last;
    final down = await tester.startGesture(tester.getCenter(sample));
    await tester.pumpAndSettle();
    expect(
      find.ancestor(
        of: sample,
        matching: find.byType(TweenAnimationBuilder<double>),
      ),
      findsNothing,
    );
    await down.up();
    await tester.pumpAndSettle();
    expect(find.text('Completed taps · 1'), findsOneWidget);
  });
}
