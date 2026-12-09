import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/flutter_way/way_smart_home.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'room controls drive the diagram and preserve each lamp setting',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: WaySmartHome())),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Slider), findsNothing);
      await tester.tap(find.text('Open light controls'));
      await tester.pumpAndSettle();
      final slider = find.byType(Slider);
      await tester.ensureVisible(slider);
      await tester.tapAt(tester.getCenter(slider));
      await tester.pumpAndSettle();
      expect(find.text('50% light'), findsOneWidget);
      await tester.tap(find.text('Reading room lamp'));
      await tester.pumpAndSettle();
      expect(find.text('0% light'), findsOneWidget);
      expect(tester.widget<Slider>(slider).onChanged, isNull);
      await tester.drag(find.byType(PageView), const Offset(-420, 0));
      await tester.pumpAndSettle();
      expect(find.text('Studio lamp'), findsOneWidget);
      expect(find.text('40% light'), findsOneWidget);
      await tester.tap(find.text('Reading room'));
      await tester.pumpAndSettle();
      expect(find.text('0% light'), findsOneWidget);
      await tester.tap(find.text('Reading room lamp'));
      await tester.pumpAndSettle();
      expect(find.text('50% light'), findsOneWidget);
      await tester.tap(find.text('Close light controls'));
      await tester.pumpAndSettle();
      expect(slider, findsNothing);
    },
  );

  testWidgets(
    'reduced motion keeps the arrow static and room changes immediate',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: true),
              child: const Scaffold(body: WaySmartHome()),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(ShaderMask), findsNothing);
      await tester.tap(find.text('Studio'));
      await tester.pump();
      expect(find.text('40% light').hitTestable(), findsOneWidget);
      await tester.tap(find.text('Night view'));
      await tester.pump();
      expect(
        find.bySemanticsLabel('Studio, night, light 40 percent'),
        findsOneWidget,
      );
      await tester.tap(find.text('Open light controls'));
      await tester.pump();
      expect(find.text('Studio lamp').hitTestable(), findsOneWidget);
      expect(find.byType(ShaderMask), findsNothing);
    },
  );
}
