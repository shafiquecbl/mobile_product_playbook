import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/hold_controls.dart';
import 'package:flutter_widget_gallery/motion/queue_demo.dart';
import 'package:flutter_widget_gallery/motion/scroll_demo.dart';
import 'package:flutter_widget_gallery/motion/selection_demo.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _show(
  WidgetTester tester,
  Widget child, {
  bool reduced = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, page) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
        child: page!,
      ),
      home: Scaffold(body: child),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'cancel drains charge and a new hold must earn its full interval',
    (tester) async {
      await _show(tester, const HoldControls());
      final center = tester.getCenter(find.text('Hold to unlock'));
      double charge() => tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value!;
      final first = await tester.startGesture(center);
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 650));
      final charged = charge();
      expect(charged, greaterThan(.6));
      await first.up();
      await tester.pump();
      expect(charge(), closeTo(charged, .001));
      await tester.pump(const Duration(milliseconds: 40));
      expect(charge(), inExclusiveRange(0, charged));
      final retry = await tester.startGesture(center);
      await tester.pump(const Duration(milliseconds: 120));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Keep holding…'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 330));
      expect(find.text('Lock again'), findsOneWidget);
      await retry.up();
    },
  );

  testWidgets(
    'reselecting a plan reverses the same card from its painted position',
    (tester) async {
      await _show(tester, const SelectionDemo());
      final first = find.text('Coastal walk');
      final second = find.text('Highland trail');
      final start = tester.getTopLeft(first).dx;
      final width = tester.getTopLeft(second).dx - start;
      await tester.tap(find.text('Tomorrow'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final intermediate = tester.getTopLeft(first).dx;
      expect(intermediate, inExclusiveRange(start - width, start));
      expect(tester.getTopLeft(second).dx - intermediate, closeTo(width, .01));
      await tester.tap(find.text('Today'));
      await tester.pump();
      expect(tester.getTopLeft(first).dx, closeTo(intermediate, .01));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(first).dx, closeTo(start, .01));
    },
  );

  for (final rtl in [false, true]) {
    testWidgets(
      'plan card tracks, cancels and settles a finger drag, rtl = $rtl',
      (tester) async {
        await _show(
          tester,
          Directionality(
            textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
            child: const SelectionDemo(),
          ),
        );
        final card = find.byType(Card);
        final today = find.text('Coastal walk');
        final home = tester.getTopLeft(today).dx;
        final sign = rtl ? 1.0 : -1.0;
        final swipe = await tester.startGesture(tester.getCenter(card));
        await swipe.moveBy(Offset(sign * 25, 0));
        await swipe.moveBy(Offset(sign * 65, 0));
        await tester.pump();
        expect((tester.getTopLeft(today).dx - home) * sign, closeTo(65, 1));
        await swipe.cancel();
        await tester.pumpAndSettle();
        expect(tester.getTopLeft(today).dx, closeTo(home, 1));
        await tester.fling(card, Offset(sign * 240, 0), 900);
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Highland trail')).dx,
          closeTo(home, 1),
        );
      },
    );
  }

  testWidgets(
    'reduced-motion plan drag commits on release without translating content',
    (tester) async {
      await _show(tester, const SelectionDemo(), reduced: true);
      final card = find.byType(Card);
      final today = find.text('Coastal walk');
      final start = tester.getTopLeft(today);
      final swipe = await tester.startGesture(
        tester.getCenter(card) + const Offset(150, 0),
      );
      await swipe.moveBy(const Offset(-30, 0));
      await swipe.moveBy(Offset(-tester.getSize(card).width * .6, 0));
      await tester.pump();
      expect(tester.getTopLeft(today), start);
      await swipe.up();
      await tester.pump();
      expect(tester.getTopLeft(find.text('Highland trail')), start);
    },
  );

  for (final reduced in [false, true]) {
    testWidgets(
      'menu move swaps both visible decks, reduced motion = $reduced',
      (tester) async {
        await _show(tester, const QueueDemo(), reduced: reduced);
        final first = find.text('Coastal landforms');
        final next = find.text('Leaf structures');
        final old = tester.getTopLeft(first).dy;
        final target = tester.getTopLeft(next).dy;
        await tester.tap(find.byTooltip('Options for Coastal landforms'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Move down'));
        await tester.pump();
        if (!reduced) {
          expect(tester.getTopLeft(first).dy, closeTo(old, .1));
          await tester.pump(const Duration(milliseconds: 100));
          expect(tester.getTopLeft(first).dy, inExclusiveRange(old, target));
          expect(tester.getTopLeft(next).dy, inExclusiveRange(old, target));
        }
        if (!reduced) await tester.pumpAndSettle();
        expect(tester.getTopLeft(first).dy, closeTo(target, .1));
        expect(tester.getTopLeft(next).dy, closeTo(old, .1));
        await tester.pumpAndSettle();
      },
    );
  }

  testWidgets('reading position follows a rail jump and reverses under touch', (
    tester,
  ) async {
    await _show(tester, const ScrollDemo());
    final indicator = find.byType(LinearProgressIndicator);
    double progress() =>
        tester.widget<LinearProgressIndicator>(indicator).value!;
    expect(progress(), 0);
    await tester.tap(find.widgetWithText(ListTile, 'Tidal shelf'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    final partial = progress();
    expect(partial, greaterThan(0));
    await tester.pumpAndSettle();
    expect(progress(), greaterThan(partial));
    expect(
      tester
          .widget<ListTile>(find.widgetWithText(ListTile, 'Tidal shelf'))
          .selected,
      isTrue,
    );
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 200));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ListTile>(find.widgetWithText(ListTile, 'Tidal shelf'))
          .selected,
      isFalse,
    );
    await tester.tap(find.byTooltip('Back to start'));
    await tester.pumpAndSettle();
    expect(progress(), 0);
  });
}
