import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_carousel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/motion.dart';

Future<void> showCarousel(WidgetTester tester, {bool reduced = false}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduced),
        child: const Scaffold(body: WayCarousel()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder get pager => find.descendant(
  of: find.byType(SoftCarousel),
  matching: find.byWidgetPredicate(
    (widget) => widget is Scrollable && widget.controller is PageController,
  ),
);

Finder crop(String asset, {required bool parallax}) => find.descendant(
  of: find.byWidgetPredicate(
    (widget) => widget is SoftCarouselParallax && widget.enabled == parallax,
  ),
  matching: find.image(AssetImage(asset)),
);

void main() {
  testWidgets('swipes and arrows cross both ends using the real scene count', (
    tester,
  ) async {
    await showCarousel(tester);
    final labels = MaterialLocalizations.of(tester.element(pager));
    expect(find.text('Coastal path · 1 of 3'), findsOneWidget);
    for (final (distance, expected) in [
      (400.0, 'Evening hills · 3 of 3'),
      (-400.0, 'Coastal path · 1 of 3'),
    ]) {
      await tester.drag(pager, Offset(distance, 0));
      await tester.pumpAndSettle();
      expect(find.text(expected), findsOneWidget);
    }
    await tester.tap(find.byTooltip(labels.previousPageTooltip));
    await tester.pumpAndSettle();
    expect(find.text('Evening hills · 3 of 3'), findsOneWidget);
    await tester.tap(find.byTooltip(labels.nextPageTooltip));
    await tester.pumpAndSettle();
    expect(find.text('Coastal path · 1 of 3'), findsOneWidget);
  });

  testWidgets(
    'parallax and dots follow the drag, then reverse before release',
    (tester) async {
      await showCarousel(tester);
      final plain = crop('assets/coast.jpg', parallax: false);
      final moving = crop('assets/coast.jpg', parallax: true);
      double cropOffset() =>
          tester.getCenter(moving).dx - tester.getCenter(plain).dx;
      final labels = MaterialLocalizations.of(tester.element(pager));
      Size dotSize(int index) {
        final indicator = find.byType(SoftPageIndicator);
        return tester.getSize(
          find
              .descendant(of: indicator, matching: find.byType(DecoratedBox))
              .at(index),
        );
      }

      final settledDot = dotSize(0);
      expect(tester.getSize(moving), tester.getSize(plain));
      expect(cropOffset(), closeTo(0, .01));
      final gesture = await tester.startGesture(tester.getCenter(plain));
      await gesture.moveBy(const Offset(-24, 0));
      await gesture.moveBy(const Offset(-150, 0));
      await tester.pump();
      final dragged = cropOffset();
      expect(dragged, greaterThan(0));
      final draggedDot = dotSize(0);
      expect(draggedDot.width, lessThan(settledDot.width));
      await gesture.moveBy(const Offset(90, 0));
      await tester.pump();
      expect(cropOffset(), inExclusiveRange(0, dragged));
      expect(
        dotSize(0).width,
        inExclusiveRange(draggedDot.width, settledDot.width),
      );
      await gesture.up();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(labels.nextPageTooltip));
      await tester.pumpAndSettle();
      expect(find.text('Highland trail · 2 of 3'), findsOneWidget);
      for (final (label, style) in [
        ('Active dots', SoftDotStyle.active),
        ('Stretch dots', SoftDotStyle.stretch),
      ]) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        final dot = dotSize(1);
        expect(
          dot.width,
          style == SoftDotStyle.active ? dot.height : greaterThan(dot.height),
        );
        expect(dot.width, greaterThan(dotSize(0).width));
        expect(find.text('Highland trail · 2 of 3'), findsOneWidget);
      }
    },
  );

  testWidgets(
    'deck foreground, thumbnails and pager share one cyclic selection',
    (tester) async {
      await showCarousel(tester);
      await tester.tap(find.text('Postcard deck'));
      await tester.pumpAndSettle();
      double displacement(String asset) {
        final card = find.descendant(
          of: pager,
          matching: find.image(AssetImage(asset)),
        );
        return tester.getCenter(card).dx - tester.getCenter(pager).dx;
      }

      const coast = 'assets/coast.jpg';
      const highlands = 'assets/highlands.jpg';
      expect(displacement(coast), closeTo(0, .01));
      final adjacent = displacement(highlands);
      expect(adjacent, greaterThan(0));
      final drag = await tester.startGesture(tester.getCenter(pager));
      await drag.moveBy(const Offset(-30, 0));
      await drag.moveBy(const Offset(-140, 0));
      await tester.pump();
      final dragged = displacement(coast);
      expect(dragged, lessThan(0));
      expect(displacement(highlands), inExclusiveRange(0, adjacent));
      await drag.moveBy(const Offset(95, 0));
      await tester.pump();
      expect(displacement(coast), inExclusiveRange(dragged, 0));
      await drag.up();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Show Evening hills'));
      await tester.pumpAndSettle();
      expect(find.text('Evening hills · 3 of 3'), findsOneWidget);
      expect(displacement('assets/evening.png'), closeTo(0, .01));
      await tester.drag(pager, const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(displacement(coast), closeTo(0, .01));
      expect(find.text('Coastal path · 1 of 3'), findsOneWidget);
      await tester.tap(find.byTooltip('Show Highland trail'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Compare crops'));
      await tester.pumpAndSettle();
      expect(find.text('Highland trail · 2 of 3'), findsOneWidget);
      expect(find.byTooltip('Show Highland trail'), findsNothing);
    },
  );

  testWidgets(
    'reduced motion keeps matching crops and jumps on arrow activation',
    (tester) async {
      await showCarousel(tester, reduced: true);
      final labels = MaterialLocalizations.of(tester.element(pager));
      final plain = crop('assets/coast.jpg', parallax: false);
      final moving = crop('assets/coast.jpg', parallax: true);
      final gesture = await tester.startGesture(tester.getCenter(plain));
      await gesture.moveBy(const Offset(-24, 0));
      await gesture.moveBy(const Offset(-80, 0));
      await tester.pump();
      expect(
        tester.getCenter(moving).dx,
        closeTo(tester.getCenter(plain).dx, .01),
      );
      expect(tester.getSize(moving), tester.getSize(plain));
      await gesture.up();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(labels.nextPageTooltip));
      await tester.pump();
      expect(find.text('Highland trail · 2 of 3'), findsOneWidget);
      expect(
        tester.getCenter(crop('assets/highlands.jpg', parallax: false)).dx,
        closeTo(tester.getCenter(pager).dx, .01),
      );
    },
  );
}
