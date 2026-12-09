import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final theme in [
    AppMaterialTheme.light(),
    AppMaterialTheme.dark(),
    AppMaterialTheme.light(
      settings: ThemeSettings(radius: 4, pressFeedback: true),
    ),
    AppMaterialTheme.dark(
      settings: ThemeSettings(radius: 4, pressFeedback: true),
    ),
  ]) {
    final geometry = ThemeGeometry.ofTheme(theme);
    final optionShape = geometry.shapeOr(const StadiumBorder());
    testWidgets(
      'Dropdown faces and menu selection in ${theme.brightness.name} at ${geometry.radius ?? 'original'}',
      (tester) async {
        final heights = <double>[];
        final insets = <double>[];
        for (final name in ['DropdownButton', 'DropdownButtonFormField']) {
          final specimen = specimens.singleWhere((s) => s.name == name);
          await tester.pumpWidget(
            MaterialApp(
              key: ValueKey(name),
              theme: theme,
              home: Scaffold(
                body: Center(
                  child: SizedBox(
                    width: 300,
                    child: Builder(builder: specimen.build),
                  ),
                ),
              ),
            ),
          );
          final face = find.byType(InputDecorator).first;
          final box = tester.getRect(face);
          heights.add(box.height);
          insets.add(
            tester.getTopLeft(find.text('Form and Field').first).dx - box.left,
          );
          await tester.tapAt(Offset(box.right - 7, box.center.dy));
          await tester.pumpAndSettle();
          final selectedFace = tester.widget<Material>(
            find
                .ancestor(
                  of: find.text('Form and Field').last,
                  matching: find.byWidgetPredicate(
                    (w) => w is Material && w.shape == optionShape,
                  ),
                )
                .first,
          );
          expect(selectedFace.color, theme.colorScheme.secondaryContainer);
          final option = tester.getRect(find.byWidget(selectedFace));
          final panel = tester.getRect(
            find
                .ancestor(
                  of: find.byWidget(selectedFace),
                  matching: find.byType(ListView),
                )
                .first,
          );
          expect(option.left - panel.left, closeTo(option.top - panel.top, .1));
          expect(
            panel.right - option.right,
            closeTo(option.top - panel.top, .1),
          );
          final choice = find.text('Printed Matter').last;
          final press = await tester.startGesture(tester.getCenter(choice));
          if (geometry.radius != null) {
            await tester.pump();
            final pressed = tester.widget<Material>(
              find.ancestor(of: choice, matching: find.byType(Material)).first,
            );
            expect(pressed.shape, optionShape);
            expect(pressed.color, isNot(Colors.transparent));
          }
          await press.up();
          await tester.pumpAndSettle();
          final button = tester.widget<DropdownButton<int>>(
            find.byType(DropdownButton<int>),
          );
          expect(button.value, 1);
          expect(button.dropdownColor, theme.cardColor);
          expect(button.elevation, 0);
          expect(button.borderRadius, geometry.borderRadiusOr(AppRadius.r16));
        }
        expect(heights.first, closeTo(heights.last, 1));
        expect(insets.first, closeTo(insets.last, 1));
      },
    );
  }
}
