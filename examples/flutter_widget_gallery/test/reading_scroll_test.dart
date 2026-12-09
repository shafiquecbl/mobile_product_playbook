import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalog/reading_scroll_sample.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  testWidgets(
    'iOS review uses a draggable Material thumb and pull adds a reading',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppMaterialTheme.light().copyWith(
            platform: TargetPlatform.iOS,
          ),
          home: const Scaffold(
            body: Center(
              child: SizedBox(width: 350, child: ReadingScrollSample()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final bar = find.byType(Scrollbar);
      final controller = tester.widget<Scrollbar>(bar).controller!;
      final bounds = tester.getRect(bar);
      final drag = await tester.startGesture(
        Offset(bounds.right - 6, bounds.top + 24),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pump(const Duration(milliseconds: 150));
      for (var i = 0; i < 10; i++) {
        await drag.moveBy(const Offset(0, 10));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.pump();
      await drag.up();
      expect(controller.offset, greaterThan(0));
      controller.jumpTo(0);
      await tester.pump();
      await tester.drag(find.byType(ListView), const Offset(0, 190));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(RefreshProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Field notes · Edition 2'), findsOneWidget);
    },
  );
}
