import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_edition.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_editor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final dark in [false, true]) {
    Future<void> mount(WidgetTester tester, Widget demo) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 720);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: dark ? AppMaterialTheme.dark() : AppMaterialTheme.light(),
          home: Scaffold(body: demo),
        ),
      );
    }

    testWidgets(
      'Journal retries the draft, records once and switches destinations ($dark)',
      (tester) async {
        await mount(tester, const WayEditor());
        await tester.enterText(find.byType(TextField), 'Windward');
        await tester.tap(find.text('Animate navigation and actions'));
        await tester.tap(find.text('Fail next save'));
        await tester.tap(find.text('Save entry'));
        await tester.pump();
        expect(find.text('Saving…'), findsOneWidget);
        expect(find.byIcon(Icons.schedule), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);
        await tester.pump(const Duration(milliseconds: 750));
        await tester.pumpAndSettle();
        expect(find.text('Retry save'), findsOneWidget);
        await tester.tap(find.text('Animate navigation and actions'));
        await tester.pump();
        await tester.tap(find.text('Retry save'));
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        await tester.pump(const Duration(milliseconds: 750));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Open journal menu'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ListTile, 'Activity'));
        await tester.pumpAndSettle();
        expect(find.text('Windward'), findsOneWidget);
        expect(find.text('Saved to notebook'), findsOneWidget);
        await tester.tap(find.text('Draft'));
        await tester.pumpAndSettle();
        expect(find.text('Entry saved'), findsOneWidget);
      },
    );

    testWidgets('Edition can fail, retry, then replay its cover ($dark)', (
      tester,
    ) async {
      await mount(tester, const WayEdition());
      await tester.tap(find.text('Fail next load'));
      await tester.tap(find.text('Open edition'));
      await tester.pump(const Duration(milliseconds: 440));
      expect(find.text('Opening…'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Retry edition'));
      await tester.pump(const Duration(milliseconds: 1450));
      await tester.pumpAndSettle();
      expect(find.text('A walk along the cliffs'), findsOneWidget);
      await tester.tap(find.text('Replay cover'));
      await tester.pumpAndSettle();
      expect(find.text('Headlands'), findsOneWidget);
    });
  }
}
