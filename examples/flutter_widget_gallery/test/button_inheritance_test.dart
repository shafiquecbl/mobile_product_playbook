import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/material.dart' as soft show IconButton;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalog/inventory_tables.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  for (final factory in [AppMaterialTheme.light, AppMaterialTheme.dark]) {
    final theme = factory();
    testWidgets(
      'Inventory trailing controls align in ${theme.brightness.name}',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 900);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(
              body: SingleChildScrollView(child: EditionInventory()),
            ),
          ),
        );
        final filter = tester.getRect(find.byIcon(Icons.filter_alt_outlined));
        final next = find.byIcon(Icons.chevron_right);
        expect(tester.getRect(next).right, closeTo(filter.right, 2));
        for (final glyph in [Icons.chevron_left, Icons.chevron_right]) {
          final bounds = tester.getRect(find.widgetWithIcon(IconButton, glyph));
          expect(bounds.width, greaterThanOrEqualTo(48));
          expect(bounds.height, greaterThanOrEqualTo(48));
        }
        await tester.tap(next);
        await tester.pumpAndSettle();
        expect(find.text('7–12 of 24'), findsOneWidget);
      },
    );
    testWidgets(
      'Material action defaults follow the ${theme.brightness.name} scheme and type',
      (tester) async {
        Future<void> render(ThemeData data) => tester.pumpWidget(
          MaterialApp(
            theme: data,
            themeAnimationDuration: Duration.zero,
            home: Scaffold(
              body: Column(
                children: [
                  TextButton(onPressed: () {}, child: const Text('OK')),
                  soft.IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.tune),
                  ),
                  soft.IconButton.filled(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                  ),

                  soft.IconButton.filledTonal(
                    onPressed: () {},
                    icon: const Icon(Icons.edit),
                  ),
                  FilledButton(onPressed: () {}, child: const Text('Regular')),
                  FilledButton.tonal(
                    onPressed: () {},
                    child: const Text('Tonal'),
                  ),
                  ElevatedButton(onPressed: () {}, child: const Text('Raised')),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Outlined'),
                  ),
                  const ElevatedButton(
                    onPressed: null,
                    child: Text('Unavailable'),
                  ),
                ],
              ),
            ),
          ),
        );
        Material face(String label) => tester.widget<Material>(
          find
              .ancestor(of: find.text(label), matching: find.byType(Material))
              .first,
        );
        TextStyle label(String value) =>
            DefaultTextStyle.of(tester.element(find.text(value))).style;

        await render(theme);
        Material iconFace(IconData icon) => tester.widget<Material>(
          find
              .ancestor(of: find.byIcon(icon), matching: find.byType(Material))
              .first,
        );
        expect(iconFace(Icons.tune).color?.a ?? 0, 0);
        expect(iconFace(Icons.add).color, theme.cardColor);
        expect(
          iconFace(Icons.edit).color,
          theme.colorScheme.secondaryContainer,
        );
        final plain = tester.getRect(
          find.widgetWithIcon(soft.IconButton, Icons.tune),
        );
        expect(plain.width, greaterThanOrEqualTo(48));
        expect(tester.getTopLeft(find.byIcon(Icons.tune)).dx, plain.left);

        final textAction = tester.getRect(
          find.widgetWithText(TextButton, 'OK'),
        );
        expect(textAction.width, greaterThanOrEqualTo(48));
        expect(textAction.height, greaterThanOrEqualTo(48));
        expect(tester.getTopLeft(find.text('OK')).dx, textAction.left);
        expect(face('Regular').color, const Color(0xFFCEF391));
        expect(label('Regular').color, theme.colorScheme.onPrimary);
        expect(
          tester.getSize(find.widgetWithText(FilledButton, 'Regular')).height,
          52,
        );
        expect(face('Tonal').color, theme.colorScheme.secondaryContainer);
        expect(face('Outlined').color, theme.cardColor);
        expect(
          (face('Outlined').shape! as OutlinedBorder).side.color,
          theme.colorScheme.outline,
        );
        expect(face('Raised').elevation, .5);
        expect(face('Raised').color, theme.colorScheme.surfaceContainerLow);
        expect(face('Unavailable').elevation, 0);

        final next = theme.copyWith(
          colorScheme: theme.colorScheme.copyWith(
            primary: Colors.indigo,
            onPrimary: Colors.white,
          ),
          textTheme: theme.textTheme.copyWith(
            labelLarge: theme.textTheme.labelLarge!.copyWith(fontSize: 19),
          ),
        );
        await render(next);
        await tester.pumpAndSettle();
        expect(face('Regular').color, Colors.indigo);
        expect(label('Regular').color, Colors.white);
        expect(label('Regular').fontSize, 19);
        expect(label('Raised').fontSize, 19);
        expect(face('Tonal').color, theme.colorScheme.secondaryContainer);
      },
    );
  }
}
