import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/motion.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets(
      'reading library preserves a saved article, reading and summary in ${dark ? "dark" : "light"} mode',
      (tester) async {
        tester.platformDispatcher.defaultRouteNameTestValue = '/motion/library';
        addTearDown(tester.platformDispatcher.clearDefaultRouteNameTestValue);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(410, 940);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(const WidgetGallery());
        await tester.pumpAndSettle();
        if (dark) {
          await tester.tap(find.byTooltip('Switch to dark mode'));
          await tester.pumpAndSettle();
        }
        expect(find.byType(SoftAnimatedList<int>), findsOneWidget);
        await tester.tap(find.text('Save article'));
        await tester.pumpAndSettle();
        expect(find.text('Saved articles · 3'), findsOneWidget);
        await tester.tap(find.byTooltip('Remove The night sky in autumn'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 140));
        await tester.tap(find.text('Undo'));
        await tester.pumpAndSettle();
        expect(find.text('Saved articles · 3'), findsOneWidget);

        await tester.tap(find.byTooltip('Refresh options'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Simulate failed refresh'));
        await tester.pumpAndSettle();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        expect(find.text('Couldn’t refresh suggestion'), findsOneWidget);
        expect(find.text('Saved articles · 3'), findsOneWidget);
        await tester.tap(find.text('Retry'));
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        expect(find.text('A salt marsh at work'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('article-1')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        await tester.tap(find.text('Stop'));
        await tester.pumpAndSettle();
        final stopped = tester
            .widget<SoftStreamingText>(find.byType(SoftStreamingText))
            .text;
        await tester.pump(const Duration(seconds: 1));
        expect(
          tester.widget<SoftStreamingText>(find.byType(SoftStreamingText)).text,
          stopped,
        );
        await tester.ensureVisible(find.byKey(const ValueKey('article-0')));
        await tester.tap(find.byKey(const ValueKey('article-0')));
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
        final finished = tester.widget<SoftStreamingText>(
          find.byType(SoftStreamingText),
        );
        expect(finished.text, endsWith('the sea returns.'));
        expect(finished.isStreaming, isFalse);
      },
    );
  }
}
