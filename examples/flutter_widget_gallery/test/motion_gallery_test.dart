import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:flutter_widget_gallery/motion/motion_gallery.dart';
import 'package:flutter_widget_gallery/theme_review_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  testWidgets(
    'A direct group link opens the lab and returns through its index',
    (tester) async {
      tester.platformDispatcher.defaultRouteNameTestValue = '/motion/selection';
      addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);
      await tester.pumpWidget(const WidgetGallery());
      await tester.pumpAndSettle();
      expect(find.text('Walking plan'), findsOneWidget);
      expect(find.byType(ThemeReviewPage, skipOffstage: false), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Motion gallery'), findsOneWidget);
      await tester.tap(find.byTooltip('Widget gallery'));
      await tester.pumpAndSettle();
      expect(find.text('Theme review'), findsOneWidget);
    },
  );

  for (final dark in [false, true]) {
    testWidgets('All motion groups open in order on a phone, dark=$dark', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 812);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: dark ? AppMaterialTheme.dark() : AppMaterialTheme.light(),
          initialRoute: '/motion',
          routes: {
            '/motion': (_) => MotionGallery(onThemeChanged: (_) {}),
            for (final group in MotionGroup.values)
              group.route: (_) =>
                  MotionGallery(group: group, onThemeChanged: (_) {}),
          },
        ),
      );
      await tester.tap(find.text(MotionGroup.press.title));
      for (final group in MotionGroup.values) {
        // Ambient scenes can keep animating until paused.
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 550));
        await tester.pump();
        expect(tester.takeException(), isNull, reason: group.title);
        expect(find.text('Group ${group.index + 1} of 12'), findsOneWidget);
        expect(
          tester.getSize(find.byType(group.demo.runtimeType)).height,
          greaterThan(120),
          reason: group.title,
        );
        if (group != MotionGroup.values.last) {
          await tester.tap(find.byTooltip('Next group'));
        }
      }
      await tester.tap(find.text('All groups'));
      await tester.pumpAndSettle();
      expect(find.text('Motion gallery'), findsOneWidget);
    });
  }
}
