import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalog/inline_dates_review.dart';
import 'package:flutter_widget_gallery/catalog/study_app_info.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final theme in [AppMaterialTheme.light(), AppMaterialTheme.dark()]) {
    testWidgets(
      'Gallery gutters and linked dates in ${theme.brightness.name}',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 1100);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Builder(builder: studyAppInfo),
                    const InlineDatesReview(),
                  ],
                ),
              ),
            ),
          ),
        );
        final field = find.byType(InputDatePickerFormField);
        final tile = tester.getRect(find.byType(Card).first);
        final fieldRect = tester.getRect(field);
        expect(fieldRect.left, tile.left);
        expect(fieldRect.right, tile.right);
        final month = find.text('January 2026');
        expect(tester.getTopLeft(month).dx, closeTo(fieldRect.left, 1));
        final arrow = find.byIcon(Icons.chevron_right).first;
        final arrowFace = find
            .ancestor(of: arrow, matching: find.byType(Material))
            .first;
        expect(tester.getTopRight(arrowFace).dx, closeTo(fieldRect.right, 1));
        await tester.tap(find.text('15').first);
        await tester.pumpAndSettle();
        final editor = find.descendant(
          of: field,
          matching: find.byType(EditableText),
        );
        expect(
          tester.widget<EditableText>(editor).controller.text,
          '01/15/2026',
        );
        await tester.tap(find.text('2027').last);
        await tester.pumpAndSettle();
        expect(
          tester.widget<EditableText>(editor).controller.text,
          '01/15/2027',
        );
        await tester.enterText(editor, '02/29/2028');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        expect(find.text('February 2028'), findsOneWidget);
      },
    );
  }
}
