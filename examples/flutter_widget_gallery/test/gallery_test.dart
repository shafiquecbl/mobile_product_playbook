import 'package:flutter_widget_gallery/specimen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:flutter_widget_gallery/specimen_page.dart';

void main() {
  testWidgets('Search, open a control, change the selection and return', (
    tester,
  ) async {
    await tester.pumpWidget(const WidgetGallery());
    await tester.ensureVisible(find.text('Browse Material widgets'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Browse Material widgets'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Checkbox');
    await tester.pump();
    await tester.tap(find.widgetWithText(ListTile, 'Checkbox'));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
    await tester.tap(find.byTooltip('Reset example'));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('3 components'), findsOneWidget);
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pump();
    expect(
      find.text(
        '${specimens.where((item) => item.sdkLibrary == SdkLibrary.material).length} components',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Every component detail mounts at phone width', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final failed = <String>[];
    for (final item in specimens) {
      await tester.pumpWidget(
        MaterialApp(
          home: SpecimenPage(
            key: ValueKey(item.name),
            item: item,
            onThemeChanged: (_) {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 60));
      final error = tester.takeException();
      if (error != null) failed.add('${item.name} → $error');
    }
    expect(failed, isEmpty);
  });
}
