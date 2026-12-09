import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/navigation_demo.dart';
import 'package:flutter_widget_gallery/motion/queue_demo.dart';
import 'package:flutter_widget_gallery/motion/reveal_demo.dart';
import 'package:flutter_widget_gallery/motion/scroll_demo.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _show(
  WidgetTester tester,
  Widget page, {
  bool reduceMotion = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: child!,
      ),
      home: Scaffold(body: page),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'chapter reveal reverses and first available entry can be selected before the last',
    (tester) async {
      await _show(tester, const RevealDemo());
      await tester.tap(find.text('Chapters'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 125));
      expect(find.text('Golden hour'), findsNothing);
      await tester.tap(find.text('Chapters'));
      await tester.pumpAndSettle();
      expect(find.text('Cliff walk'), findsNothing);
      await tester.tap(find.text('Chapters'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 280));
      await tester.tap(find.text('Cliff walk'));
      await tester.pumpAndSettle();
      expect(find.text('From the headland'), findsOneWidget);
      expect(find.text('Golden hour'), findsNothing);
    },
  );

  testWidgets('reduced motion opens all chapters in one frame', (tester) async {
    await _show(tester, const RevealDemo(), reduceMotion: true);
    await tester.tap(find.text('Chapters'));
    await tester.pump();
    await tester.tap(find.text('Golden hour'));
    await tester.pump();
    expect(find.text('The last light'), findsOneWidget);
  });

  testWidgets(
    'interactive back can cancel and then restore the same trail and scroll offset',
    (tester) async {
      await _show(tester, const NavigationDemo());
      await tester.drag(find.byType(ListView), const Offset(0, -230));
      await tester.pumpAndSettle();
      final scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      final position = scrollable.position.pixels;
      expect(position, greaterThan(0));
      await tester.tap(find.text('Highland pass'));
      await tester.pumpAndSettle();
      expect(find.textContaining('The winding route'), findsOneWidget);
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      final swipe = await tester.startGesture(const Offset(2, 300));
      await swipe.moveBy(const Offset(26, 0));
      await swipe.moveBy(const Offset(145, 0));
      await tester.pump(const Duration(milliseconds: 100));
      expect(navigator.userGestureInProgress, isTrue);
      await tester.pump(const Duration(milliseconds: 200));
      await swipe.up();
      await tester.pumpAndSettle();
      expect(find.textContaining('The winding route'), findsOneWidget);
      final complete = await tester.startGesture(const Offset(2, 300));
      await complete.moveBy(const Offset(24, 0));
      await complete.moveBy(const Offset(520, 0));
      await tester.pump(const Duration(milliseconds: 100));
      await complete.up();
      await tester.pumpAndSettle();
      expect(find.textContaining('The winding route'), findsNothing);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      expect(scrollable.position.pixels, closeTo(position, 1));
    },
  );

  testWidgets(
    'Card grows through an intermediate frame and tracks a reversible photo pull',
    (tester) async {
      await _show(tester, const NavigationDemo());
      final card = find
          .ancestor(of: find.text('The headland'), matching: find.byType(Card))
          .first;
      final origin = tester.getRect(card);
      await tester.tap(find.text('The headland'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 195));
      final surface = find.byKey(const ValueKey('soft-expand-surface'));
      final intermediate = tester.getRect(surface);
      expect(intermediate.width, greaterThan(origin.width));
      await tester.pumpAndSettle();
      final full = tester.getRect(surface);
      expect(intermediate.width, lessThan(full.width));
      final photo = find.byKey(const ValueKey('soft-expand-cover'));
      final drag = await tester.startGesture(tester.getCenter(photo));
      await drag.moveBy(const Offset(0, 22));
      await drag.moveBy(const Offset(0, 90));
      await tester.pump();
      expect(tester.getSize(surface).width, lessThan(full.width));
      await tester.pump(const Duration(milliseconds: 250));
      await drag.up();
      await tester.pumpAndSettle();
      expect(tester.getRect(surface), full);
      await tester.fling(photo, const Offset(0, 210), 900);
      await tester.pumpAndSettle();
      expect(surface, findsNothing);
      expect(tester.getRect(card), origin);
    },
  );

  testWidgets('The expanded trail lands on an already visible, matching card', (
    tester,
  ) async {
    await _show(tester, const NavigationDemo());
    await tester.tap(find.text('The headland'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Back'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 340));
    final surface = find.byKey(const ValueKey('soft-expand-surface'));
    final original = find.descendant(
      of: find.byType(NavigationDemo),
      matching: find.text('The headland'),
    );
    expect(original, findsOneWidget);
    final ancestors = find.ancestor(
      of: original,
      matching: find.byType(Opacity),
    );
    expect(
      tester.widgetList<Opacity>(ancestors).map((item) => item.opacity),
      isNot(contains(0.0)),
      reason: 'The list card must already paint behind the final flight frame.',
    );
    expect(
      find.descendant(
        of: surface,
        matching: find.byIcon(Icons.check_circle_outline),
      ),
      findsOneWidget,
    );
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pumpAndSettle();
    expect(surface, findsNothing);
    expect(original, findsOneWidget);
  });

  testWidgets(
    'Reduced motion skips expansion and the original Hero remains selectable',
    (tester) async {
      await _show(tester, const NavigationDemo(), reduceMotion: true);
      await tester.tap(find.text('The headland'));
      await tester.pump();
      final surface = find.byKey(const ValueKey('soft-expand-surface'));
      expect(tester.getSize(surface), tester.getSize(find.byType(Navigator)));
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hero'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('The headland'));
      await tester.pumpAndSettle();
      expect(surface, findsNothing);
      expect(find.textContaining('Follow the path'), findsOneWidget);
    },
  );

  testWidgets(
    'queue inserts, reorders, removes and preserves item identities',
    (tester) async {
      await _show(tester, const QueueDemo());
      await tester.tap(find.text('Add deck'));
      await tester.pumpAndSettle();
      expect(find.text('5 decks'), findsOneWidget);
      final ocean = find.byKey(const ValueKey('queue-4'));
      final coast = find.byKey(const ValueKey('queue-0'));
      expect(
        tester.getTopLeft(ocean).dy,
        lessThan(tester.getTopLeft(coast).dy),
      );
      final handle = find.descendant(
        of: ocean,
        matching: find.byType(ReorderableDragStartListener),
      );
      final drag = await tester.startGesture(tester.getCenter(handle));
      await tester.pump(const Duration(milliseconds: 100));
      for (var i = 0; i < 8; i++) {
        await drag.moveBy(const Offset(0, 18));
        await tester.pump(const Duration(milliseconds: 40));
      }
      await drag.up();
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(ocean).dy,
        greaterThan(tester.getTopLeft(coast).dy),
      );
      final draggedTop = tester.getTopLeft(ocean).dy;
      await tester.tap(find.byTooltip('Options for Ocean currents'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Move up'));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(ocean).dy, lessThan(draggedTop));
      await tester.tap(find.byTooltip('Options for Ocean currents'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove deck'));
      await tester.pumpAndSettle();
      expect(find.text('Ocean currents'), findsNothing);
      expect(find.text('4 decks'), findsOneWidget);
      expect(coast, findsOneWidget);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('5 decks'), findsOneWidget);
      expect(ocean, findsOneWidget);
      expect(tester.getTopLeft(ocean).dy, lessThan(draggedTop));
    },
  );

  testWidgets(
    'reader hides and recovers tools on reversal, adapts width and retains its position',
    (tester) async {
      final view = tester.view;
      view.devicePixelRatio = 1;
      view.physicalSize = const Size(390, 640);
      addTearDown(view.resetDevicePixelRatio);
      addTearDown(view.resetPhysicalSize);
      await _show(tester, const ScrollDemo());
      final reader = find.byType(CustomScrollView);
      final scroll = tester.state<ScrollableState>(
        find.descendant(of: reader, matching: find.byType(Scrollable)),
      );
      await tester.drag(reader, const Offset(0, -420));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Back to start').hitTestable(), findsNothing);
      await tester.drag(reader, const Offset(0, 65));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Back to start').hitTestable(), findsOneWidget);
      final offset = scroll.position.pixels;
      view.physicalSize = const Size(920, 640);
      await tester.pumpAndSettle();
      expect(find.text('On this walk'), findsOneWidget);
      expect(scroll.position.pixels, closeTo(offset, 1));
      await tester.tap(find.widgetWithText(ListTile, 'Old signal tower'));
      await tester.pumpAndSettle();
      expect(scroll.position.pixels, greaterThan(offset));
      await tester.drag(reader, const Offset(0, 80));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Back to start'));
      await tester.pumpAndSettle();
      expect(scroll.position.pixels, 0);
    },
  );
}
