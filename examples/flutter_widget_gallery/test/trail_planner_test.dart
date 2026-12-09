import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets(
      'Trail planner holds, confirms, saves and undoes in ${dark ? "dark" : "light"} mode',
      (tester) async {
        tester.platformDispatcher.defaultRouteNameTestValue =
            '/motion/trail-planner';
        addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(const WidgetGallery());
        await tester.pumpAndSettle();
        if (dark) {
          await tester.tap(find.byTooltip('Switch to dark mode'));
          await tester.pumpAndSettle();
        }

        await tester.tap(find.byTooltip('Save Headland walk'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 90));
        await tester.tap(find.byTooltip('Unsave Headland walk'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Favourite trails'));
        await tester.pumpAndSettle();
        expect(
          find.text('Your saved trails will appear here.'),
          findsOneWidget,
        );
        Navigator.of(
          tester.element(find.text('Your saved trails will appear here.')),
        ).pop();
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Save Headland walk'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Favourite trails'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Remove saved trail'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Save Headland walk'), findsOneWidget);

        final add = find.byTooltip('Add a walker');
        await tester.tap(add);
        await tester.pumpAndSettle();
        expect(find.text('3 walkers'), findsOneWidget);
        final repeat = await tester.startGesture(tester.getCenter(add));
        await tester.pump(const Duration(milliseconds: 650));
        await tester.pump(const Duration(milliseconds: 390));
        await repeat.up();
        await tester.pumpAndSettle();
        final label = tester
            .widget<Text>(find.textContaining(RegExp(r'^\d+ walkers$')))
            .data!;
        expect(int.parse(label.split(' ').first), greaterThan(3));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text(label), findsOneWidget);

        final confirm = find.text('Hold to confirm walk');
        final early = await tester.startGesture(tester.getCenter(confirm));
        await tester.pump(const Duration(milliseconds: 200));
        await early.up();
        await tester.pumpAndSettle();
        expect(confirm, findsOneWidget);
        final full = await tester.startGesture(tester.getCenter(confirm));
        await tester.pump(const Duration(milliseconds: 150));
        await tester.pump(const Duration(milliseconds: 850));
        await full.up();
        await tester.pumpAndSettle();
        expect(find.text('Walk confirmed for $label.'), findsOneWidget);
        await tester.tap(find.text('Edit plan'));
        await tester.pumpAndSettle();
        expect(confirm, findsOneWidget);
      },
    );
  }
}
