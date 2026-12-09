import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('gallery settings persist across navigation and brightness', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 850);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const WidgetGallery());
    await tester.tap(find.byTooltip('Gallery options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Radius preview'));
    await tester.pumpAndSettle();
    for (final (label, value) in [
      ('8 dp', 8.0),
      ('4 dp', 4.0),
      ('Square', 0.0),
    ]) {
      await tester.tap(find.widgetWithText(ChoiceChip, label));
      await tester.pumpAndSettle();
      final theme = Theme.of(
        tester.element(find.byType(CheckboxListTile).last),
      );
      expect(ThemeGeometry.ofTheme(theme).radius, value);
      final shape = theme.checkboxTheme.shape!;
      expect(
        shape.getOuterPath(const Rect.fromLTWH(0, 0, 18, 18)).getBounds().width,
        24,
      );
      expect(shape, isNot(isA<CircleBorder>()));
    }
    await tester.tap(find.byTooltip('Sort lessons'));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(find.text('Oldest first')));
    await tester.pumpAndSettle();
    expect(find.text('Working with fractions'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.text('Theme review')));
    expect(theme.brightness, Brightness.dark);
    expect(ThemeGeometry.ofTheme(theme).radius, 0);
  });
}
