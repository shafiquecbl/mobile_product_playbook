import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/motion/live_data_demo.dart';
import 'package:flutter_widget_gallery/motion/loading_demo.dart';
import 'package:flutter_widget_gallery/motion/notice_demo.dart';
import 'package:flutter_widget_gallery/motion/sheet_demo.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> open(WidgetTester tester, Widget demo) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: demo)));

  testWidgets('Sheet expands under drag and keeps its note after dismissal', (
    tester,
  ) async {
    await open(tester, const SheetDemo());
    await tester.tap(find.text('Open field notes'));
    await tester.pumpAndSettle();
    final list = find.descendant(
      of: find.byType(DraggableScrollableSheet),
      matching: find.byType(ListView),
    );
    final heightBefore = tester.getSize(list).height;
    await tester.dragFrom(
      tester.getTopLeft(list) + const Offset(48, 22),
      const Offset(0, -220),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(list).height, greaterThan(heightBefore));
    await tester.enterText(find.byType(TextField), 'Walk at low tide');
    final view = tester.view;
    addTearDown(view.resetViewInsets);
    view.viewInsets = FakeViewPadding(bottom: 220 * view.devicePixelRatio);
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.byType(TextField)).dy,
      lessThan(view.physicalSize.height / view.devicePixelRatio - 220),
    );
    view.resetViewInsets();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close field notes'));
    await tester.pumpAndSettle();
    expect(find.text('Walk at low tide'), findsOneWidget);
    await tester.tap(find.text('Open field notes'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'Walk at low tide',
    );
  });

  testWidgets(
    'A cancelled load stays cancelled and a failed load can recover',
    (tester) async {
      await open(tester, const LoadingDemo());
      await tester.tap(find.text('Load photo'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.text('Cancel'));
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Download cancelled'), findsOneWidget);
      await tester.tap(find.text('Fast'));
      await tester.tap(find.text('Fail next request'));
      await tester.tap(find.text('Load photo'));
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
      expect(find.text('Photo unavailable'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
      expect(find.text('Photo ready offline'), findsOneWidget);
    },
  );

  testWidgets(
    'Fast result resolves the same frame and refresh retains the photo',
    (tester) async {
      await open(tester, const LoadingDemo());
      final photo = find.byType(Image);
      final original = tester.element(photo);
      final card = tester.getRect(find.byType(Card));
      double exposure() => tester
          .widget<FadeTransition>(
            find
                .ancestor(of: photo, matching: find.byType(FadeTransition))
                .first,
          )
          .opacity
          .value;

      await tester.tap(find.text('Fast'));
      await tester.tap(find.text('Load photo'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 90));
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Downloading photo'), findsNothing);
      await tester.pump(const Duration(milliseconds: 25));
      await tester.pump(const Duration(milliseconds: 100));
      expect(exposure(), inExclusiveRange(.14, 1));
      expect(tester.getRect(find.byType(Card)), card);
      await tester.pumpAndSettle();
      expect(exposure(), 1);
      await tester.tap(find.text('Slow'));
      await tester.tap(find.text('Fail next request'));
      await tester.tap(find.text('Load again'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(exposure(), 1);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.text('Couldn’t refresh photo'), findsOneWidget);
      expect(tester.element(photo), same(original));
      expect(exposure(), 1);
    },
  );

  testWidgets('Reduced motion replaces delayed spinning with a static status', (
    tester,
  ) async {
    await open(
      tester,
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: LoadingDemo(),
      ),
    );
    await tester.tap(find.text('Load photo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.hourglass_top), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Photo ready offline'), findsOneWidget);
    expect(
      tester
          .widget<FadeTransition>(
            find
                .ancestor(
                  of: find.byType(Image),
                  matching: find.byType(FadeTransition),
                )
                .first,
          )
          .opacity
          .value,
      1,
    );
  });

  testWidgets('Successive notices can undo one archived note independently', (
    tester,
  ) async {
    await open(tester, const NoticeDemo());
    await tester.tap(find.text('Archive next note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archive next note'));
    await tester.pumpAndSettle();
    expect(find.text('1 note remaining'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Undo archive of Tidal pools'));
    await tester.pumpAndSettle();
    expect(find.text('2 notes remaining'), findsOneWidget);
    expect(find.text('Salt marsh archived'), findsOneWidget);
    expect(find.text('Tidal pools archived'), findsNothing);
  });

  testWidgets('Undo during a second arrival preserves the other notice', (
    tester,
  ) async {
    await open(tester, const NoticeDemo());
    await tester.tap(find.text('Archive next note'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archive next note'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 90));
    final secondNotice = find.text('Salt marsh archived');
    final slide = find
        .ancestor(of: secondNotice, matching: find.byType(SlideTransition))
        .first;
    expect(
      tester.widget<SlideTransition>(slide).position.value.dy,
      inExclusiveRange(-.18, 0),
    );
    await tester.tap(find.bySemanticsLabel('Undo archive of Salt marsh'));
    await tester.pumpAndSettle();
    expect(find.text('2 notes remaining'), findsOneWidget);
    expect(find.text('Salt marsh'), findsOneWidget);
    expect(secondNotice, findsNothing);
    expect(find.text('Tidal pools archived'), findsOneWidget);
    await tester.tap(find.byTooltip('Dismiss notice for Tidal pools'));
    await tester.pumpAndSettle();
    expect(find.text('2 notes remaining'), findsOneWidget);
  });

  testWidgets(
    'Only the incoming word fades and Stop preserves the visible reply',
    (tester) async {
      await open(tester, const LiveDataDemo());
      await tester.tap(find.text('Start reply'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 125));
      await tester.pump(const Duration(milliseconds: 35));
      final line = tester.widget<Text>(find.text('Visit rock'));
      final spans = (line.textSpan! as TextSpan).children!;
      expect((spans.first as TextSpan).text, 'Visit ');
      expect(spans.first.style?.color, isNull);
      expect(spans.last.style!.color!.a, inExclusiveRange(0, 1));
      await tester.tap(find.text('Stop'));
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('Visit rock'), findsOneWidget);
      expect(find.bySemanticsLabel('Visit rock'), findsOneWidget);
      expect(find.text('Stop'), findsNothing);
    },
  );

  testWidgets('Switching a streaming reply cancels its earlier words', (
    tester,
  ) async {
    await open(tester, const LiveDataDemo());
    await tester.tap(find.text('Start reply'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.tap(find.text('Next reply'));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 130));
    }
    expect(
      find.text(
        'Salt marsh grasses trap sediment and shelter young fish as the water rises.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('low tide'), findsNothing);
    await tester.tap(find.text('High tide'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 160));
    double waterline() => tester
        .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
        .heightFactor!;
    final rising = waterline();
    expect(rising, inExclusiveRange(.52, .88));
    expect(find.text('${(rising * 100).round()} cm'), findsOneWidget);
    await tester.tap(find.text('Low tide'));
    await tester.pump();
    expect(waterline(), closeTo(rising, .001));
    await tester.pump(const Duration(milliseconds: 130));
    expect(waterline(), inExclusiveRange(.24, rising));
    await tester.pumpAndSettle();
    expect(find.text('24 cm'), findsOneWidget);
  });

  testWidgets(
    'Reduced motion shows the whole reply and final tide value immediately',
    (tester) async {
      await open(
        tester,
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: LiveDataDemo(),
        ),
      );
      await tester.tap(find.text('Start reply'));
      await tester.pump();
      expect(
        find.text(
          'Visit rock pools near low tide. Look for small crabs among the seaweed.',
        ),
        findsOneWidget,
      );
      expect(find.text('Stop'), findsNothing);
      await tester.tap(find.text('High tide'));
      await tester.pump();
      expect(find.text('88 cm'), findsOneWidget);
    },
  );
}
