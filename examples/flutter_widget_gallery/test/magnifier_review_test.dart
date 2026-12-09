import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';

void main() {
  testWidgets(
    'Dragging a word selection displays the Material text magnifier',
    (tester) async {
      final sample = specimens.singleWhere(
        (item) => item.name == 'TextMagnifier',
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.android),
          home: Scaffold(body: Builder(builder: sample.build)),
        ),
      );
      final origin =
          tester.getTopLeft(find.byType(EditableText)) + const Offset(24, 9);
      final gesture = await tester.startGesture(origin);
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await gesture.moveBy(const Offset(45, 0));
      await tester.pump();
      expect(find.byType(TextMagnifier), findsOneWidget);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(find.byType(TextMagnifier), findsNothing);
    },
  );
}
