import 'package:material_ui/material_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final theme in [AppMaterialTheme.light(), AppMaterialTheme.dark()]) {
    testWidgets('Chip faces and menus in ${theme.brightness.name}', (
      tester,
    ) async {
      final colors = theme.chipTheme.color!;
      Color? fill(String text) {
        final ink = tester.widget<Ink>(
          find.ancestor(of: find.text(text), matching: find.byType(Ink)).first,
        );
        return (ink.decoration as ShapeDecoration).color;
      }

      Future<void> tap(String label) async {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Column(
              children: [
                for (final name in ['InputChip', 'ActionChip', 'RawChip'])
                  Builder(
                    builder: specimens.singleWhere((s) => s.name == name).build,
                  ),
              ],
            ),
          ),
        ),
      );
      expect(fill('Design'), theme.cardColor);
      final pointer = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await pointer.addPointer();
      await pointer.moveTo(tester.getCenter(find.text('Design')));
      await tester.pumpAndSettle();
      expect(fill('Design'), colors.resolve({WidgetState.hovered}));
      await pointer.removePointer();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(fill('Design'), colors.resolve({WidgetState.focused}));
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await tap('Design');
      expect(fill('Design'), colors.resolve({WidgetState.selected}));
      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      expect(fill('Add Design'), theme.cardColor);
      await tap('Add Design');
      expect(fill('Design'), theme.cardColor);
      final press = await tester.startGesture(
        tester.getCenter(find.text('Bookmark')),
      );
      await tester.pump(const Duration(milliseconds: 150));
      expect(fill('Bookmark'), colors.resolve({WidgetState.pressed}));
      await press.up();
      await tester.pumpAndSettle();
      expect(fill('Remove bookmark'), colors.resolve({WidgetState.selected}));
      expect(fill('Unavailable'), colors.resolve({WidgetState.disabled}));
      await tap('Priority');
      expect(
        DefaultTextStyle.of(tester.element(find.text('Priority'))).style.color,
        theme.chipTheme.checkmarkColor,
      );
      expect(
        (theme.popupMenuTheme.shape! as OutlinedBorder).side,
        BorderSide.none,
      );
      expect(theme.menuTheme.style!.side!.resolve({}), BorderSide.none);
    });
  }
}
