import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/motion.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets(
      'Trail pack combines the three package interactions, dark=$dark',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 760);
        tester.platformDispatcher.defaultRouteNameTestValue =
            '/motion/flutter-way/trail-pack';
        tester.platformDispatcher.platformBrightnessTestValue = dark
            ? Brightness.dark
            : Brightness.light;
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
        await tester.pumpWidget(const WidgetGallery());
        await tester.pumpAndSettle();
        expect(find.byType(SoftDragPanel), findsOneWidget);
        expect(find.byType(SoftShimmerHint), findsOneWidget);
        expect(find.byType(SoftActionFeedback), findsOneWidget);
        await tester.drag(find.text('Pack contents'), const Offset(0, -200));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Collapse pack contents'), findsOneWidget);
        await tester.tap(find.text('Show file sizes'));
        await tester.pumpAndSettle();
        expect(find.text('18 MB'), findsOneWidget);
        await tester.tap(find.text('Field recordings'));
        await tester.pumpAndSettle();
        expect(find.text('Save pack · 34 MB').hitTestable(), findsOneWidget);
        await tester.ensureVisible(find.text('Fail next save'));
        await tester.tap(find.text('Fail next save'));
        await tester.pump();
        await tester.tap(find.text('Save pack · 34 MB').hitTestable());
        await tester.pump();
        expect(
          tester
              .widget<SoftActionFeedback>(find.byType(SoftActionFeedback))
              .state,
          SoftActionState.working,
        );
        await tester.pump(const Duration(milliseconds: 1200));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Retry save').hitTestable());
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1200));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<SoftActionFeedback>(find.byType(SoftActionFeedback))
              .state,
          SoftActionState.success,
        );
        await tester.tap(find.byTooltip('Collapse pack contents'));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<CheckboxListTile>(
                find.widgetWithText(CheckboxListTile, 'Field recordings'),
              )
              .value,
          isTrue,
        );
      },
    );
  }
}
