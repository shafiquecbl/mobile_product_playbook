import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_challenge.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_choreography.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_drag.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> open(WidgetTester tester, Widget demo, {bool reduced = false}) =>
      tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: Scaffold(
              body: Center(
                child: SizedBox(width: 390, height: 570, child: demo),
              ),
            ),
          ),
        ),
      );

  testWidgets(
    'task panel follows the held drag; button collapses it and retains checks',
    (tester) async {
      await open(tester, const WayDrag());
      final handle = find.text('Packing list');
      final start = tester.getCenter(handle);
      final gesture = await tester.startGesture(start);
      await gesture.moveBy(const Offset(0, -25));
      await gesture.moveBy(const Offset(0, -85));
      await tester.pump();
      expect(tester.getCenter(handle).dy, lessThan(start.dy - 40));
      await gesture.moveBy(const Offset(0, -110));
      await gesture.up();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pack the field recorder'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Collapse task panel'));
      await tester.pumpAndSettle();
      expect(tester.getCenter(handle).dy, closeTo(start.dy, 1));
      expect(find.text('1 of 4 ready'), findsOneWidget);
    },
  );

  testWidgets(
    'archive can reverse mid-flight and can stop at an inspected position',
    (tester) async {
      await open(tester, const WayChoreography());
      await tester.tap(find.text('Archive print'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 380));
      expect(
        tester.widget<Slider>(find.byType(Slider)).value,
        inExclusiveRange(0, 1),
      );
      await tester.tap(find.text('Restore print'));
      await tester.pumpAndSettle();
      expect(tester.widget<Slider>(find.byType(Slider)).value, 0);
      await tester.tapAt(tester.getCenter(find.byType(Slider)));
      await tester.pumpAndSettle();
      expect(
        tester.widget<Slider>(find.byType(Slider)).value,
        closeTo(.5, .05),
      );
    },
  );

  testWidgets('reduced motion applies endpoints directly', (tester) async {
    await open(tester, const WayDrag(), reduced: true);
    final handle = find.text('Packing list');
    final start = tester.getCenter(handle);
    await tester.tap(find.byTooltip('Expand task panel'));
    await tester.pump();
    expect(tester.getCenter(handle).dy, lessThan(start.dy - 100));
    await open(tester, const WayChoreography(), reduced: true);
    await tester.tap(find.text('Archive print'));
    await tester.pump();
    expect(tester.widget<Slider>(find.byType(Slider)).value, 1);
  });

  testWidgets(
    'onboarding keeps a draft on reversal and validates a local profile',
    (tester) async {
      await open(tester, const WayChallenge(), reduced: true);
      await tester.tap(find.text('Get started'));
      await tester.pump();
      await tester.tap(find.text('Create profile'));
      await tester.pump();
      expect(find.text('Enter a display name.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'River');
      await tester.tap(find.byTooltip('Back to introduction'));
      await tester.pump();
      await tester.tap(find.text('Get started'));
      await tester.pump();
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'River',
      );
      await tester.tap(find.text('Create profile'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome, River'), findsOneWidget);
    },
  );
  testWidgets(
    'dark compact layouts keep each primary control reachable at large text',
    (tester) async {
      for (final example in <(Widget, Finder)>[
        (const WayDrag(), find.byTooltip('Expand task panel')),
        (const WayChoreography(), find.text('Archive print')),
        (const WayChallenge(), find.text('Get started')),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(),
            home: Scaffold(
              body: MediaQuery(
                data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
                child: Center(
                  child: SizedBox(width: 320, height: 450, child: example.$1),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(example.$2);
        await tester.pumpAndSettle();
        expect(example.$2.hitTestable(), findsOneWidget);
        await tester.tap(example.$2);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    },
  );
}
