import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:flutter_widget_gallery/autocomplete_comparison/comparison_page.dart';
import 'package:flutter_widget_gallery/autocomplete_menu.dart';
import 'package:flutter_widget_gallery/autocomplete_comparison/soft_field.dart'
    as soft;

void main() {
  for (final dark in [false, true]) {
    testWidgets(
      'Soft import matches the approved popup geometry and colors (dark=$dark)',
      (tester) async {
        final theme = dark ? SoftSurfaceTheme.dark() : SoftSurfaceTheme.light();
        Widget host(Widget child) => MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: 320, child: child),
            ),
          ),
        );

        final snapshots = <Object>[];
        for (final useApprovedBuilder in [true, false]) {
          final focus = FocusNode();
          final controller = TextEditingController();
          final field = useApprovedBuilder
              ? Autocomplete<String>(
                  textEditingController: controller,
                  focusNode: focus,
                  optionsBuilder: (_) => const [
                    'Algebra',
                    'Linear algebra',
                    'Boolean algebra',
                  ],
                  optionsViewBuilder: (_, select, options) =>
                      AutocompleteMenu(options: options, onSelected: select),
                )
              : soft.lessonField(focus, controller);
          await tester.pumpWidget(host(field));
          await tester.tap(find.byType(TextField));
          await tester.enterText(find.byType(TextField), 'al');
          await tester.pumpAndSettle();
          final row = find.text('Algebra');
          final layers = find.ancestor(
            of: row,
            matching: find.byType(Material),
          );
          final panel = layers
              .evaluate()
              .map((e) => e.widget as Material)
              .firstWhere(
                (m) =>
                    m.clipBehavior == Clip.antiAlias &&
                    m.shape == theme.popupMenuTheme.shape,
              );
          final highlight = layers
              .evaluate()
              .map((e) => e.widget as Material)
              .firstWhere(
                (m) => m.color == theme.colorScheme.secondaryContainer,
              );
          snapshots.add((
            tester.getRect(row),
            tester.getRect(find.byWidget(panel)),
            highlight.shape,
            highlight.color,
            panel.color,
            panel.elevation,
          ));
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pump();
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pumpAndSettle();
          expect(controller.text, 'Linear algebra');
          expect(layers, findsNothing);
          await tester.pumpWidget(const SizedBox());
          focus.dispose();
          controller.dispose();
        }
        expect(snapshots.first, snapshots.last);
      },
    );
  }

  for (final soft in [false, true]) {
    testWidgets('Comparison opens and selects a real option (soft=$soft)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: SoftSurfaceTheme.light(),
          home: AutocompleteComparisonPage(softImport: soft),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Boolean algebra'));
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'Boolean algebra',
      );
      expect(find.text('Linear algebra'), findsNothing);
    });
  }
}
