import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_widget_gallery/autocomplete_menu.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';

void main() {
  for (final mode in Brightness.values) {
    testWidgets('Review groups in ${mode.name}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 1300);
      final dispatcher = tester.platformDispatcher;
      dispatcher.platformBrightnessTestValue = mode;
      addTearDown(dispatcher.clearPlatformBrightnessTestValue);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const WidgetGallery());
      await tester.tap(find.byTooltip('Gallery options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Approved compositions'));
      await tester.pumpAndSettle();
      final title = find.descendant(
        of: find
            .byWidgetPredicate(
              (w) =>
                  w is TextField &&
                  w.decoration?.labelText == 'Collection title',
            )
            .first,
        matching: find.byType(EditableText),
      );
      await tester.ensureVisible(title);
      await tester.enterText(title, 'A');
      await tester.pumpAndSettle();
      expect(find.text('Use at least 3 characters'), findsOneWidget);
      await tester.enterText(title, 'Art studies');
      await tester.pumpAndSettle();
      expect(find.text('Use at least 3 characters'), findsNothing);
      final book = find.descendant(
        of: find.byType(Autocomplete<String>).first,
        matching: find.byType(EditableText),
      );
      await tester.ensureVisible(book);
      await tester.enterText(book, 'Print');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Printed Matter').first);
      await tester.pumpAndSettle();
      expect(
        tester.widget<EditableText>(book).controller.text,
        'Printed Matter',
      );
      await tester.enterText(book, 'missing title');
      await tester.pumpAndSettle();
      expect(find.byType(AutocompleteMenu), findsNothing);
      await tester.enterText(book, 't');
      await tester.pumpAndSettle();
      final menu = find.byType(AutocompleteMenu);
      final popup = PopupMenuTheme.of(tester.element(menu));
      final surface = tester.widget<Material>(
        find.descendant(of: menu, matching: find.byType(Material)).first,
      );
      expect(surface.color, popup.color);
      expect(surface.shape, popup.shape);
      expect(surface.elevation, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(
        tester.widget<EditableText>(book).controller.text,
        'Colour Studies',
      );
      expect(menu, findsNothing);
      final stepper = find.byType(Stepper).first;
      await tester.ensureVisible(stepper);
      await tester.pumpAndSettle();
      final marker = find
          .descendant(
            of: stepper,
            matching: find.byWidgetPredicate(
              (w) =>
                  w is AnimatedContainer &&
                  w.decoration is BoxDecoration &&
                  (w.decoration! as BoxDecoration).shape == BoxShape.circle,
            ),
          )
          .first;
      expect(
        tester.getTopLeft(marker).dx,
        tester.getTopLeft(find.text('Stepper').first).dx,
      );
      final next = find
          .descendant(of: stepper, matching: find.text('Continue'))
          .hitTestable()
          .first;
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(tester.widget<Stepper>(stepper).currentStep, 2);
    });
  }
}
