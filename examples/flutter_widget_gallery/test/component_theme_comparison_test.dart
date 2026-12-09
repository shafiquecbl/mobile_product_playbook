import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/component_theme_comparison.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  testWidgets('all three comparisons follow a live light/dark change', (
    tester,
  ) async {
    for (final theme in [AppMaterialTheme.light(), AppMaterialTheme.dark()]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: const Scaffold(body: ComponentThemeComparison()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Reading list'), findsNWidgets(3));
      final paints = tester
          .widgetList<Material>(
            find.descendant(
              of: find.byType(Card),
              matching: find.byType(Material),
            ),
          )
          .toList();
      expect(paints[0].color, theme.cardTheme.color);
      expect(paints[0].shape, theme.cardTheme.shape);
      expect(paints[1].color, theme.colorScheme.surfaceContainerLow);
      expect(paints[1].elevation, greaterThan(paints[0].elevation));
      expect(
        (paints[2].shape! as RoundedRectangleBorder).side.color,
        theme.colorScheme.secondary,
      );
      expect(paints[2].color, paints[0].color);
    }
  });
}
