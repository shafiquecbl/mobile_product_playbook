import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/reusable_motion_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/motion.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets(
      'Combined reading plan uses all five interactions in ${dark ? "dark" : "light"} mode',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: dark ? SoftSurfaceTheme.dark() : SoftSurfaceTheme.light(),
            home: ReusableMotionPage(onThemeChanged: (_) {}),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Complete a section'));
        await tester.pumpAndSettle();
        expect(find.text('Reading progress · 50%'), findsOneWidget);
        await tester.drag(find.byType(SoftSwipePanels), const Offset(-420, 0));
        await tester.pumpAndSettle();
        expect(find.text('Reading progress · 0%'), findsOneWidget);
        await tester.tap(find.text('Study notes'));
        await tester.pumpAndSettle();
        final note = find.textContaining('Follow the contour lines');
        expect(note, findsOneWidget);
        await tester.tap(find.text('Following the ridge'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Back'), findsOneWidget);
        expect(note, findsOneWidget);
        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Today'));
        await tester.pumpAndSettle();
        expect(find.text('Reading progress · 50%'), findsOneWidget);
      },
    );
  }
}
