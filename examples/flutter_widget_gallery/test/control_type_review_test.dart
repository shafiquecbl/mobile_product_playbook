import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/theme_preview/control_type_review.dart';
import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets('Real specimens resolve both candidate sizes, dark=$dark', (
      t,
    ) async {
      final theme = dark ? AppMaterialTheme.dark() : AppMaterialTheme.light();
      await t.pumpWidget(
        MaterialApp(
          theme: theme,
          home: ControlTypeReview(onThemeChanged: (_) {}),
        ),
      );
      for (final entry in {
        'Selection': 'Day',
        'Menus': 'Duplicate',
        'Editing': 'Uppercase',
        'Chips': 'Personal',
      }.entries) {
        await t.tap(find.widgetWithText(Tab, entry.key));
        await t.pumpAndSettle();
        final labels = find.byWidgetPredicate(
          (w) => w is RichText && w.text.toPlainText() == entry.value,
        );
        expect(labels, findsNWidgets(2));
        expect(
          t
              .renderObjectList<RenderParagraph>(labels)
              .map((p) => p.text.style?.fontSize),
          [16.0, 14.0],
        );
      }
      expect(t.takeException(), isNull);
    });
  }
}
