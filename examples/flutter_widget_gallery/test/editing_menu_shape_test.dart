import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final theme in [AppMaterialTheme.light(), AppMaterialTheme.dark()]) {
    for (final name in [
      'DesktopTextSelectionToolbar',
      'SpellCheckSuggestionsToolbar',
    ]) {
      testWidgets(
        '$name uses the popup shape in the ${theme.brightness.name} editor',
        (tester) async {
          final sample = specimens.singleWhere((item) => item.name == name);
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: Scaffold(body: Builder(builder: sample.build)),
            ),
          );
          await tester.tap(find.byType(TextField));
          await tester.pumpAndSettle();
          final editor = tester.state<EditableTextState>(
            find.byType(EditableText),
          );
          final spelling = name.startsWith('Spell');
          editor.widget.controller.selection = spelling
              ? const TextSelection(baseOffset: 9, extentOffset: 12)
              : const TextSelection(baseOffset: 0, extentOffset: 6);
          editor.showToolbar();
          await tester.pumpAndSettle();
          final action = find.text(spelling ? 'book' : 'Cut');
          expect(action, findsOneWidget);
          final panels = tester.widgetList<Material>(
            find.ancestor(of: action, matching: find.byType(Material)),
          );
          expect(
            panels.where(
              (panel) =>
                  panel.shape == theme.popupMenuTheme.shape &&
                  panel.clipBehavior == Clip.antiAlias,
            ),
            hasLength(1),
          );
          await tester.tap(action);
          await tester.pumpAndSettle();
          expect(
            editor.widget.controller.text,
            spelling ? 'Read the book' : ' this passage to edit it.',
          );
        },
      );
    }
  }
}
