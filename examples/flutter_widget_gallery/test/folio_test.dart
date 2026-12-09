import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:flutter_widget_gallery/folio/weekly_dial.dart';
import 'package:soft_ui_flutter/material.dart';

void main() {
  testWidgets(
    'period label fits alongside the title or on the narrow app bar',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final width in [402.0, 320.0]) {
        tester.view.physicalSize = Size(width, 844);
        await tester.pumpWidget(const WidgetGallery(startInFolio: true));
        await tester.pumpAndSettle();
        final bar = find.byType(AppBar);
        final title = find.descendant(of: bar, matching: find.text('Work'));
        final editor = find.descendant(
          of: bar,
          matching: find.byType(EditableText),
        );
        final field = tester.widget<EditableText>(editor);
        final label = TextPainter(
          text: TextSpan(text: field.controller.text, style: field.style),
          textDirection: TextDirection.ltr,
        )..layout();
        expect(tester.getSize(editor).width, greaterThanOrEqualTo(label.width));
        label.dispose();
        if (width == 320) {
          expect(
            tester.getRect(editor).top,
            greaterThan(tester.getRect(title).bottom),
          );
        }
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets(
    'flat records align with the page and framed records retain insets',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(402, 874);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const WidgetGallery(startInFolio: true));
      await tester.pumpAndSettle();
      for (final mode in [Brightness.light, Brightness.dark]) {
        if (mode == Brightness.dark) {
          await tester.tap(find.byTooltip('Switch appearance'));
          await tester.pumpAndSettle();
        }
        for (final preset in ['Flat', 'Layered outline', 'Studio', 'Tonal']) {
          await tester.tap(find.byTooltip('Choose theme preset'));
          await tester.pumpAndSettle();
          await tester.tap(find.text(preset).last);
          await tester.pumpAndSettle();
          final title = find.text('Spring campaign handoff');
          final card = find.widgetWithText(Card, 'Spring campaign handoff');
          final inset = preset == 'Flat' ? 0.0 : 16.0;
          expect(
            tester.getTopLeft(title).dx -
                tester.getTopLeft(find.text('Task queue')).dx,
            inset,
          );
          final count = find.descendant(
            of: card,
            matching: find.text('3 of 5'),
          );
          expect(
            tester.getRect(card).right - tester.getRect(count).right,
            inset,
          );
          expect(tester.getSize(card).height, greaterThanOrEqualTo(48));
        }
      }
    },
  );

  testWidgets(
    'Work, directory, profile, and activity share the same studio session',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const WidgetGallery(startInFolio: true));
      await tester.pumpAndSettle();
      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder.last);
        await tester.tap(finder.last);
        await tester.pumpAndSettle();
      }

      void checkHeader(String title) {
        final bar = find.byType(AppBar);
        final heading = find.descendant(
          of: find.byTooltip('Choose theme preset'),
          matching: find.text(title),
        );
        expect(heading, findsOneWidget);
        expect(
          tester.widget<Text>(heading).style,
          Theme.of(tester.element(heading)).textTheme.headlineMedium,
        );
        expect(
          find.descendant(
            of: bar,
            matching: find.byIcon(Icons.palette_outlined),
          ),
          findsNothing,
        );
        expect(
          find.descendant(of: bar, matching: find.byType(DropdownMenu<bool>)),
          title == 'Work' ? findsOneWidget : findsNothing,
        );
        expect(find.byTooltip('Show studio activity'), findsNothing);
      }

      checkHeader('Work');
      expect(find.text('72%'), findsOneWidget);
      final dial = find.descendant(
        of: find.byType(WeeklyDial),
        matching: find.byType(CustomPaint),
      );
      final taskCard = find.widgetWithText(Card, 'Spring campaign handoff');
      expect(
        tester.getRect(dial).left,
        closeTo(tester.getRect(taskCard).left, 1),
      );
      expect(
        tester.getRect(dial).right,
        closeTo(tester.getRect(taskCard).right, 1),
      );
      await tap(find.byTooltip('Activity period'));
      for (final label in ['This week', 'Last week']) {
        final row = find.text(label).hitTestable().last;
        final text = tester.renderObject<RenderParagraph>(
          find.descendant(of: row, matching: find.byType(RichText)).first,
        );
        expect(text.text.style?.fontSize, 14, reason: label);
      }
      await tap(find.text('Last week'));
      expect(find.text('68%'), findsOneWidget);
      await tap(find.text('Spring campaign handoff'));
      await tap(find.text('Imani Reed'));
      expect(find.bySemanticsLabel('Work'), findsNothing);
      expect(
        tester.getSize(find.widgetWithText(FilledButton, 'Contact')),
        tester.getSize(find.widgetWithText(FilledButton, 'View CV')),
      );
      await tap(find.text('View CV'));
      expect(find.text('Résumé'), findsOneWidget);
      await tap(find.text('Close'));
      await tap(find.text('Contact'));
      expect(find.text('imani@folio.example'), findsOneWidget);
      Navigator.pop(tester.element(find.text('Copy email')));
      await tester.pumpAndSettle();
      await tap(find.byTooltip('Back'));
      expect(find.text('Assigned to'), findsOneWidget);
      Navigator.pop(tester.element(find.text('Assigned to')));
      await tester.pumpAndSettle();
      await tap(find.bySemanticsLabel('People'));
      checkHeader('People');
      await tap(find.byType(SearchBar));
      await tester.enterText(find.byType(EditableText).last, 'design lead');
      await tester.pumpAndSettle();
      expect(find.text('Search results (1)'), findsOneWidget);
      final inputTheme = Theme.of(
        tester.element(find.byType(EditableText).last),
      ).inputDecorationTheme;
      final focusSide = inputTheme.focusedBorder!.borderSide;
      final fieldOutline = find.byWidgetPredicate((widget) {
        if (widget is! DecoratedBox || widget.decoration is! ShapeDecoration) {
          return false;
        }
        final shape = (widget.decoration as ShapeDecoration).shape;
        return shape is OutlinedBorder && shape.side == focusSide;
      });
      expect(fieldOutline, findsOneWidget);
      expect(find.text('Leo Park').hitTestable(), findsOneWidget);
      await tap(find.text('Leo Park'));
      expect(find.text('View CV'), findsOneWidget);
      await tap(find.byTooltip('Back'));
      expect(find.text('Search results (1)'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tap(find.bySemanticsLabel('Work'));
      await tap(find.text('Spring campaign handoff'));
      await tap(find.text('Move to Review'));
      expect(find.text('Move to Review?'), findsOneWidget);
      final cancel = find.widgetWithText(OutlinedButton, 'Cancel');
      final confirm = find.widgetWithText(FilledButton, 'Move task');
      expect(tester.getSize(cancel), tester.getSize(confirm));
      await tap(find.text('Cancel'));
      expect(find.text('Assigned to'), findsOneWidget);
      await tap(find.text('Move to Review'));
      await tap(find.widgetWithText(FilledButton, 'Move task'));
      await tap(find.text('Review'));
      expect(find.text('Spring campaign handoff'), findsOneWidget);
      await tap(find.bySemanticsLabel('Activity'));
      checkHeader('Activity');
      expect(find.textContaining('Moved to Review'), findsWidgets);
      await tap(find.byTooltip('Switch appearance'));
      expect(
        Theme.of(tester.element(find.text('Studio feed'))).brightness,
        Brightness.dark,
      );
      expect(tester.takeException(), isNull);
    },
  );

  for (final reduced in [false, true]) {
    testWidgets(
      'Filter and tab transitions preserve the last choice and scroll (reduced motion: $reduced)',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 720);
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
            FakeAccessibilityFeatures(disableAnimations: reduced);
        addTearDown(
          tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue,
        );
        await tester.pumpWidget(const WidgetGallery(startInFolio: true));
        await tester.pumpAndSettle();
        final viewport = find.byType(ListView).first;
        final scroll = tester
            .state<ScrollableState>(
              find
                  .descendant(of: viewport, matching: find.byType(Scrollable))
                  .first,
            )
            .position;
        expect(tester.getBottomLeft(viewport).dy, 720);
        await tester.tap(find.text('Review'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 80));
        expect(find.text('Review brand assets'), findsOneWidget);
        expect(
          find.text('Spring campaign handoff'),
          reduced ? findsNothing : findsOneWidget,
        );
        await tester.tap(find.text('Active'));
        await tester.pumpAndSettle();
        expect(find.text('Spring campaign handoff'), findsOneWidget);
        expect(find.text('Review brand assets'), findsNothing);
        await tester.drag(viewport, const Offset(0, -230));
        await tester.pumpAndSettle();
        final offset = scroll.pixels;
        expect(offset, greaterThan(0));
        await tester.tap(find.bySemanticsLabel('People'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 65));
        final tabOpacity = find
            .ancestor(
              of: find.text('Project leads'),
              matching: find.byType(Opacity),
            )
            .first;
        final value = tester.widget<Opacity>(tabOpacity).opacity;
        expect(
          value,
          reduced ? equals(1.0) : allOf(greaterThan(0.0), lessThan(1.0)),
        );
        await tester.tap(find.bySemanticsLabel('Activity'));
        await tester.pumpAndSettle();
        expect(find.text('Studio feed'), findsOneWidget);
        await tester.tap(find.bySemanticsLabel('Work'));
        await tester.pumpAndSettle();
        expect(scroll.pixels, closeTo(offset, 0.01));
        expect(find.text('Spring campaign handoff'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
