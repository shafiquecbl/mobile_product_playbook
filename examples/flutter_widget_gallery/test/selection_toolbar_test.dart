import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalog/cupertino_editing.dart';

void main() {
  for (final specimen in cupertinoEditing.where(
    (entry) => entry.family == 'Editing menus',
  )) {
    testWidgets('${specimen.name} applies an action to the sample text', (
      tester,
    ) async {
      final spelling = specimen.name.contains('SpellCheck');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: Builder(builder: specimen.build)),
        ),
      );
      await tester.tap(
        find.text(
          spelling ? 'Show spelling suggestions' : 'Show editing actions',
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(spelling ? 'Bridge' : 'Uppercase'));
      await tester.pumpAndSettle();
      expect(find.text(spelling ? 'Bridge' : 'RIDGE'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
