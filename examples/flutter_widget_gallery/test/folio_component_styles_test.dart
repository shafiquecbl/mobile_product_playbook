import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/folio/component_styles.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

void main() {
  Map<FolioGroup, Object> groups(ThemeData t) => {
    FolioGroup.cards: t.cardTheme,
    FolioGroup.controls: (t.chipTheme, t.filledButtonTheme, t.iconButtonTheme),
    FolioGroup.fields: (
      t.searchBarTheme,
      t.inputDecorationTheme,
      t.dropdownMenuTheme.inputDecorationTheme,
    ),
    FolioGroup.tabs: t.tabBarTheme,
    FolioGroup.menus: (
      t.popupMenuTheme,
      t.menuTheme,
      t.dropdownMenuTheme.menuStyle,
    ),
  };

  for (final preset in ThemePreset.values) {
    final settings = ThemeSettings(preset: preset);
    for (final base in [
      AppMaterialTheme.light(settings: settings),
      AppMaterialTheme.dark(settings: settings),
    ]) {
      test(
        '${preset.name} ${base.brightness.name} isolates every selectable finish',
        () {
          final styles = FolioStyles();
          addTearDown(styles.dispose);
          for (final group in FolioGroup.values) {
            for (final finish in group.choices.where(
              (f) => f != FolioFinish.preset,
            )) {
              styles.choose(group, finish);
              final changed = styles.apply(base);
              expect(changed.colorScheme, base.colorScheme);
              expect(
                changed.inputDecorationTheme.focusedBorder,
                base.inputDecorationTheme.focusedBorder,
              );
              for (final other in FolioGroup.values.where((g) => g != group)) {
                expect(
                  groups(changed)[other],
                  groups(base)[other],
                  reason: '$group changed $other',
                );
              }
              styles.choose(group, FolioFinish.preset);
              expect(styles.apply(base), same(base));
            }
          }
          for (final group in FolioGroup.values) {
            styles.choose(group, FolioFinish.outlined);
          }
          final t = styles.apply(base);
          expect(
            (t.cardTheme.shape as OutlinedBorder).side.style,
            BorderStyle.solid,
          );
          expect(t.filledButtonTheme, base.filledButtonTheme);
          expect(t.elevatedButtonTheme, base.elevatedButtonTheme);
          expect(
            t.cardColor,
            base.cardColor,
            reason: 'Legacy button fill stays independent of card finishing',
          );
          expect(t.iconButtonTheme, base.iconButtonTheme);
          expect(t.chipTheme.side!.style, BorderStyle.solid);
          expect(
            t.inputDecorationTheme.enabledBorder!.borderSide.style,
            BorderStyle.solid,
          );
          expect(t.tabBarTheme.indicator, isA<ShapeDecoration>());
          expect(
            (t.popupMenuTheme.shape as OutlinedBorder).side.style,
            BorderStyle.solid,
          );
          final reverse = FolioStyles();
          for (final group in FolioGroup.values.reversed) {
            reverse.choose(group, FolioFinish.outlined);
          }
          expect(reverse.apply(base).dropdownMenuTheme, t.dropdownMenuTheme);
          reverse.dispose();
          expect(t.listTileTheme.shape, t.cardTheme.shape);
          expect(t.listTileTheme.tileColor, t.cardTheme.color);
          expect(t.expansionTileTheme.collapsedShape, t.cardTheme.shape);
          expect(t.carouselViewTheme.shape, t.cardTheme.shape);
          expect(
            (t.dataTableTheme.decoration as ShapeDecoration).shape,
            t.cardTheme.shape,
          );
          expect(
            SoftSurfaceTheme.secondaryTabs(t).indicator,
            t.tabBarTheme.indicator,
          );
          styles.choose(FolioGroup.tabs, FolioFinish.underline);
          expect(
            SoftSurfaceTheme.secondaryTabs(styles.apply(base)).indicator,
            isA<UnderlineTabIndicator>(),
          );
          styles.reset();
          expect(styles.apply(base), same(base));
        },
      );
    }
  }
  for (final mode in Brightness.values) {
    testWidgets(
      'rendered period field and menu remain independent in ${mode.name}',
      (tester) async {
        final styles = FolioStyles();
        addTearDown(styles.dispose);
        final base = mode == Brightness.light
            ? SoftSurfaceTheme.light()
            : SoftSurfaceTheme.dark();
        for (final group in [FolioGroup.menus, FolioGroup.fields]) {
          styles.reset();
          styles.choose(group, FolioFinish.tonal);
          final other = group == FolioGroup.menus
              ? FolioGroup.fields
              : FolioGroup.menus;
          styles.choose(other, FolioFinish.outlined);
          final themed = styles.apply(base);
          final panel = themed.dropdownMenuTheme.menuStyle!;
          final field = themed.inputDecorationTheme;
          expect(
            panel.side!.resolve({})!.style,
            group == FolioGroup.menus ? BorderStyle.none : BorderStyle.solid,
          );
          expect(
            field.enabledBorder!.borderSide.style,
            group == FolioGroup.fields ? BorderStyle.none : BorderStyle.solid,
          );
          const options = [
            DropdownMenuEntry(value: 0, label: 'This week'),
            DropdownMenuEntry(value: 1, label: 'Last week'),
          ];
          for (final control in <Widget>[
            const DropdownMenu<int>(
              initialSelection: 0,
              dropdownMenuEntries: options,
            ),
            DropdownMenuFormField<int>(
              initialSelection: 0,
              dropdownMenuEntries: options,
            ),
          ]) {
            await tester.pumpWidget(
              MaterialApp(
                theme: themed,
                home: Scaffold(body: control),
              ),
            );
            await tester.pumpAndSettle();
            final editor = tester.widget<InputDecorator>(
              find.byType(InputDecorator).first,
            );
            expect(editor.decoration.fillColor, field.fillColor);
            expect(editor.decoration.enabledBorder, field.enabledBorder);
            await tester.tap(find.byType(EditableText).first);
            await tester.pumpAndSettle();
            final option = find.text('Last week').hitTestable().last;
            final surfaces = tester.widgetList<Material>(
              find.ancestor(of: option, matching: find.byType(Material)),
            );
            expect(
              surfaces.any(
                (surface) =>
                    surface.color == panel.backgroundColor!.resolve({}) &&
                    surface.shape is OutlinedBorder &&
                    (surface.shape! as OutlinedBorder).side ==
                        panel.side!.resolve({}),
              ),
              isTrue,
            );
            await tester.tap(option);
            await tester.pumpAndSettle();
            expect(
              tester
                  .widget<EditableText>(find.byType(EditableText).first)
                  .controller
                  .text,
              'Last week',
            );
            await tester.pumpWidget(const SizedBox());
          }
        }
      },
    );
  }
  testWidgets(
    'Folio remembers independent choices across presets and brightness',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const WidgetGallery(startInFolio: true));
      await tester.pumpAndSettle();
      Future<void> tap(Finder f) async {
        await tester.tap(f.last);
        await tester.pumpAndSettle();
      }

      Future<void> menu(String entry) async {
        await tap(find.byTooltip('Choose theme preset'));
        await tap(find.text(entry));
      }

      Future<void> choose(String group, String finish) async {
        await tap(find.byTooltip('$group style'));
        await tap(find.byType(PopupMenuItem<FolioFinish>).havingLabel(finish));
      }

      await menu('Component styles');
      await choose('Controls', 'Outlined');
      await choose('Tabs', 'Underline');
      await tap(find.text('Done'));
      await menu('Tonal');
      await tap(find.byTooltip('Switch appearance'));
      final theme = Theme.of(tester.element(find.byTooltip('Activity period')));
      expect(theme.brightness, Brightness.dark);
      expect(theme.chipTheme.side!.style, BorderStyle.solid);
      expect(theme.tabBarTheme.indicator, isA<UnderlineTabIndicator>());
      await menu('Component styles');
      expect(find.text('Preset'), findsNWidgets(3));
      await tap(find.text('Reset styles'));
      expect(find.text('Preset'), findsNWidgets(5));
      await tap(find.text('Done'));
      expect(tester.takeException(), isNull);
    },
  );
}

extension on Finder {
  Finder havingLabel(String text) =>
      find.descendant(of: this, matching: find.text(text));
}
