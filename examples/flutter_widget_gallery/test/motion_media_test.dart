import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/ambient_demo.dart';
import 'package:flutter_widget_gallery/motion/media_demo.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showDemo(
  WidgetTester tester,
  Widget body, {
  bool reduced = false,
}) => tester.pumpWidget(
  MaterialApp(
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: reduced),
      child: Scaffold(body: body),
    ),
  ),
);

void main() {
  testWidgets('camera flight stops at touch down and zoom can reset', (
    tester,
  ) async {
    await showDemo(tester, const MediaDemo());
    final view = find.byType(InteractiveViewer);
    final camera = tester
        .widget<InteractiveViewer>(view)
        .transformationController!;
    await tester.ensureVisible(find.text('Ridgeline'));
    await tester.tap(find.text('Ridgeline'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    final interim = camera.value.clone();
    expect(interim.getMaxScaleOnAxis(), greaterThan(1));
    final touch = await tester.startGesture(tester.getCenter(view));
    await tester.pump(const Duration(seconds: 1));
    expect(camera.value, interim);
    await touch.moveBy(const Offset(-32, 6));
    await touch.moveBy(const Offset(-20, 2));
    await touch.up();
    await tester.tap(find.byTooltip('Reset view'));
    await tester.pumpAndSettle();
    expect(camera.value.isIdentity(), isTrue);
    await tester.tap(find.byTooltip('Zoom in'));
    await tester.pumpAndSettle();
    expect(camera.value.getMaxScaleOnAxis(), greaterThan(1));
    await tester.tap(find.byTooltip('Zoom out'));
    await tester.pumpAndSettle();
    expect(camera.value.isIdentity(), isTrue);
  });

  testWidgets(
    'rapid zoom commands accumulate and distant landmarks pull into view',
    (tester) async {
      await showDemo(tester, const MediaDemo());
      final view = find.byType(InteractiveViewer);
      final camera = tester
          .widget<InteractiveViewer>(view)
          .transformationController!;
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();
      expect(camera.value.getMaxScaleOnAxis(), closeTo(2.25, .001));

      await tester.ensureVisible(find.text('Ridgeline'));
      await tester.tap(find.text('Ridgeline'));
      await tester.pumpAndSettle();
      final middle = tester.getSize(view).center(Offset.zero);
      final ridge = camera.toScene(middle);
      await tester.tap(find.text('Valley'));
      await tester.pump();
      expect((camera.toScene(middle) - ridge).distance, lessThan(.001));
      await tester.pump(const Duration(milliseconds: 270));
      final crossing = camera.toScene(middle);
      expect(camera.value.getMaxScaleOnAxis(), inExclusiveRange(1, 2.6));
      await tester.pumpAndSettle();
      final valley = camera.toScene(middle);
      expect(crossing.dx, inExclusiveRange(ridge.dx, valley.dx));
      expect(crossing.dy, inExclusiveRange(ridge.dy, valley.dy));
      expect(camera.value.getMaxScaleOnAxis(), closeTo(2.6, .001));
    },
  );

  testWidgets(
    'a fling coasts normally and remains at release with reduced motion',
    (tester) async {
      for (final reduced in [false, true]) {
        await showDemo(tester, const MediaDemo(), reduced: reduced);
        await tester.ensureVisible(find.text('Ridgeline'));
        await tester.tap(find.text('Ridgeline'));
        await tester.pumpAndSettle();
        final view = find.byType(InteractiveViewer);
        final camera = tester
            .widget<InteractiveViewer>(view)
            .transformationController!;
        final before = camera.value.clone();
        await tester.fling(view, const Offset(-58, 0), 700);
        final released = camera.value.clone();
        expect(released, isNot(before));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 75));
        if (reduced) {
          expect(camera.value, released);
        } else {
          expect(camera.value.storage[12], lessThan(released.storage[12]));
        }
      }
    },
  );

  testWidgets('two fingers enlarge the detail under their midpoint', (
    tester,
  ) async {
    await showDemo(tester, const MediaDemo());
    final view = find.byType(InteractiveViewer);
    final camera = tester
        .widget<InteractiveViewer>(view)
        .transformationController!;
    final midpoint = tester.getCenter(view) + const Offset(28, -22);
    final local = midpoint - tester.getTopLeft(view);
    final detail = camera.toScene(local);
    final left = await tester.startGesture(midpoint - const Offset(30, 0));
    final right = await tester.startGesture(midpoint + const Offset(30, 0));
    for (var i = 1; i <= 8; i++) {
      await left.moveTo(midpoint - Offset(30.0 + i * 5, 0));
      await right.moveTo(midpoint + Offset(30.0 + i * 5, 0));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(camera.value.getMaxScaleOnAxis(), greaterThan(1.3));
    expect((camera.toScene(local) - detail).distance, lessThan(6));
    await left.up();
    await right.up();
  });

  testWidgets(
    'favourite remains selected after feedback and repeated double taps',
    (tester) async {
      await showDemo(tester, const AmbientDemo());
      final photo = find.byKey(const ValueKey('coast-photo'));
      Future<void> doubleTapAt(Offset spot) async {
        await tester.tapAt(spot);
        await tester.pump(const Duration(milliseconds: 80));
        await tester.tapAt(spot);
        await tester.pump();
      }

      final spot = tester.getTopLeft(photo) + const Offset(70, 90);
      await doubleTapAt(spot);
      final heart = find.byKey(const ValueKey('favourite-response'));
      expect(tester.getCenter(heart), spot);
      final button = find.byTooltip('Remove from favourites');
      final destination = tester.getCenter(button);
      await tester.pump(const Duration(milliseconds: 80));
      expect(tester.getCenter(heart), spot);
      await tester.pump(const Duration(milliseconds: 210));
      final moving = tester.getCenter(heart);
      expect(
        (moving - destination).distance,
        lessThan((spot - destination).distance),
      );
      expect((moving - spot).distance, greaterThan(12));
      await tester.pump(const Duration(milliseconds: 210));
      expect((tester.getCenter(heart) - destination).distance, lessThan(10));
      await tester.pump(const Duration(seconds: 1));
      expect(heart, findsNothing);
      expect(find.byTooltip('Remove from favourites'), findsOneWidget);
      final secondSpot = spot + const Offset(50, 30);
      await doubleTapAt(secondSpot);
      expect(tester.getCenter(heart), secondSpot);
      await tester.pump(const Duration(milliseconds: 190));
      expect(find.byTooltip('Remove from favourites'), findsOneWidget);
      await tester.tap(find.byTooltip('Remove from favourites'));
      await tester.pump();
      expect(find.byTooltip('Add to favourites'), findsOneWidget);
      expect(heart, findsNothing);
    },
  );

  testWidgets('reduced motion keeps camera and wind controls usable', (
    tester,
  ) async {
    await showDemo(tester, const MediaDemo(), reduced: true);
    await tester.ensureVisible(find.text('Ridgeline'));
    await tester.tap(find.text('Ridgeline'));
    await tester.pump();
    final view = tester.widget<InteractiveViewer>(
      find.byType(InteractiveViewer),
    );
    expect(
      view.transformationController!.value.getMaxScaleOnAxis(),
      greaterThan(2),
    );
    await showDemo(tester, const AmbientDemo(), reduced: true);
    await tester.tap(find.byTooltip('Add to favourites'));
    await tester.pump();
    expect(find.byTooltip('Remove from favourites'), findsOneWidget);
    expect(find.byKey(const ValueKey('favourite-response')), findsNothing);
    expect(find.text('Reduced motion'), findsOneWidget);
    await tester.ensureVisible(find.text('Gust'));
    await tester.tap(find.text('Gust'));
    await tester.pumpAndSettle();
    expect(find.text('18 knots'), findsOneWidget);
  });
  testWidgets(
    'wind accepts a new target, freezes when paused and suspends in background',
    (tester) async {
      await showDemo(tester, const AmbientDemo());
      final painting = find
          .descendant(
            of: find.byKey(const ValueKey('coast-photo')),
            matching: find.byType(CustomPaint),
          )
          .first;
      final painter = tester.widget<CustomPaint>(painting).painter!;
      double paintedStreakWidth() {
        final canvas = TestRecordingCanvas();
        painter.paint(canvas, tester.getSize(painting));
        final path =
            canvas.invocations.first.invocation.positionalArguments.first
                as Path;
        return path.getBounds().width;
      }

      var updates = 0;
      painter.addListener(() => updates++);
      await tester.ensureVisible(find.text('Gust'));
      final initial = paintedStreakWidth();
      await tester.tap(find.text('Gust'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 70));
      expect(find.text('18 knots'), findsOneWidget);
      final accelerating = paintedStreakWidth();
      expect(accelerating, greaterThan(initial));
      await tester.pump(const Duration(milliseconds: 100));
      final faster = paintedStreakWidth();
      expect(faster, greaterThan(accelerating));
      await tester.tap(find.text('Light'));
      await tester.pump(const Duration(milliseconds: 32));
      expect(find.text('3 knots'), findsOneWidget);
      expect(paintedStreakWidth(), inExclusiveRange(initial, faster));
      expect(updates, greaterThan(0));
      await tester.tap(find.text('Pause wind'));
      await tester.pump();
      final paused = updates;
      await tester.pump(const Duration(seconds: 1));
      expect(updates, paused);
      await tester.tap(find.text('Resume wind'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(updates, greaterThan(paused));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      final beforeBackground = updates;
      await tester.pump(const Duration(seconds: 1));
      expect(updates, beforeBackground);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(updates, greaterThan(beforeBackground));
    },
  );
}
