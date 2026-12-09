import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_basket.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final reduced in [false, true]) {
    testWidgets(
      'market quantities survive expansion and return, reduced motion = $reduced',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(disableAnimations: reduced),
              child: const Scaffold(body: WayBasket()),
            ),
          ),
        );
        Future<void> tap(String tooltip) async {
          await tester.tap(find.byTooltip(tooltip));
          await tester.pump();
          if (!reduced) await tester.pumpAndSettle();
        }

        expect(find.text(r'0 items · $0.00'), findsOneWidget);
        await tap('Add Tea tin to basket');
        await tap('Add Seed loaf to basket');
        await tap('Add Tea tin to basket');
        expect(find.byType(Chip), findsNWidgets(2));
        expect(find.text(r'3 items · $17.25'), findsOneWidget);
        await tap('Open basket');
        expect(find.byTooltip('Add Tea tin to basket'), findsNothing);
        await tap('Remove one Tea tin');
        await tap('Remove one Seed loaf');
        expect(find.byTooltip('Remove one Seed loaf'), findsNothing);
        expect(find.text(r'1 item · $6.50'), findsOneWidget);
        await tap('Add one Tea tin');
        await tap('Return to products');
        expect(find.text(r'2 items · $13.00'), findsOneWidget);
        expect(find.byType(Chip), findsOneWidget);
        await tap('Open basket');
        await tap('Remove one Tea tin');
        await tap('Remove one Tea tin');
        expect(find.textContaining('Your basket is empty'), findsOneWidget);
        expect(find.text(r'0 items · $0.00'), findsOneWidget);
        await tap('Return to products');
        expect(find.byType(Chip), findsNothing);
        expect(find.byTooltip('Add Tea tin to basket'), findsOneWidget);
      },
    );
  }
}
