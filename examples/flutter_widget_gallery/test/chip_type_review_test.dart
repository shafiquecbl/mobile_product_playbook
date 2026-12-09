import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/theme_preview/chip_type_review.dart';
import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final dark in [false, true]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Chip comparison, dark=$dark, text scale=$scale', (t) async {
        t.view.devicePixelRatio = 1;
        t.view.physicalSize = const Size(320, 710);
        addTearDown(t.view.resetPhysicalSize);
        addTearDown(t.view.resetDevicePixelRatio);
        await t.pumpWidget(
          MaterialApp(
            theme: dark ? AppMaterialTheme.dark() : AppMaterialTheme.light(),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: ChipTypeReview(onThemeChanged: (_) {}),
          ),
        );

        for (final (i, expected) in [16.0, 14.0].indexed) {
          final choice = find.widgetWithText(ChoiceChip, 'Review').at(i);
          await t.ensureVisible(choice);
          final text = t.renderObject<RenderParagraph>(
            find.descendant(of: choice, matching: find.byType(RichText)).first,
          );
          expect(text.text.style?.fontSize, expected);
          expect(text.textScaler.scale(expected), expected * scale);
          expect(t.getSize(choice).height, greaterThanOrEqualTo(48));
        }
        await t.tap(find.widgetWithText(ChoiceChip, 'Review').last);
        await t.pumpAndSettle();
        expect(
          t
              .widgetList<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Review'))
              .every((c) => c.selected),
          isTrue,
        );
        final filter = find.byType(FilterChip).last;
        await t.ensureVisible(filter);
        await t.tap(filter);
        await t.pumpAndSettle();
        expect(
          t
              .widgetList<FilterChip>(find.byType(FilterChip))
              .every((c) => c.selected),
          isTrue,
        );
        expect(t.takeException(), isNull);
      });
    }
  }
}
