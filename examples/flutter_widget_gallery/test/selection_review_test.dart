import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';

void main() {
  for (final dark in [false, true]) {
    testWidgets('Selection finishing and native input (dark = $dark)', (
      tester,
    ) async {
      await tester.pumpWidget(const WidgetGallery());
      await tester.tap(find.byTooltip('Gallery options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Approved compositions'));
      await tester.pumpAndSettle();
      if (dark) {
        await tester.tap(find.byTooltip('Switch to dark mode'));
        await tester.pumpAndSettle();
      }
      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      final segment = find.byType(SegmentedButton<int>).first;
      expect(tester.getSize(segment).height, greaterThanOrEqualTo(48));
      await tap(find.descendant(of: segment, matching: find.text('Day')));
      expect(tester.widget<SegmentedButton<int>>(segment).selected, {0});
      final toggle = find.byType(ToggleButtons);
      expect(
        tester
            .getSize(
              find
                  .descendant(of: toggle, matching: find.byType(TextButton))
                  .first,
            )
            .width,
        greaterThanOrEqualTo(68),
      );
      await tap(find.byIcon(Icons.format_italic));
      expect(tester.widget<ToggleButtons>(toggle).isSelected, [
        true,
        true,
        true,
      ]);
      final tile = find.widgetWithText(RadioListTile<int>, 'Short');
      await tap(tile);
      expect(
        tester.widget<RadioListTile<int>>(tile).controlAffinity,
        ListTileControlAffinity.trailing,
      );
      final tileGroup = tester.widget<RadioGroup<int>>(
        find.ancestor(of: tile, matching: find.byType(RadioGroup<int>)),
      );
      expect(tileGroup.groupValue, 0);
      final menu = find.widgetWithText(RadioMenuButton<String>, 'Date');
      await tap(menu);
      final radio = find.descendant(
        of: menu,
        matching: find.byType(Radio<String>),
      );
      final context = tester.element(radio);
      expect(RadioGroup.maybeOf<String>(context)!.groupValue, 'Date');
      expect(RadioTheme.of(context), Theme.of(tester.element(tile)).radioTheme);
      final theme = Theme.of(context);
      expect(
        theme.segmentedButtonTheme.style!.side!.resolve({}),
        BorderSide.none,
      );
      final checkboxFace = theme.checkboxTheme.shape!
          .getOuterPath(
            const Rect.fromLTWH(0, 0, Checkbox.width, Checkbox.width),
          )
          .getBounds();
      expect(checkboxFace.size, const Size.square(24));
      expect(tester.widget<RadioListTile<int>>(tile).radioScaleFactor * 16, 26);
      for (final (row, face, diameter) in [
        (tile, find.byType(Radio<int>), 26.0),
        (
          find.widgetWithText(CheckboxListTile, 'Include steps'),
          find.byType(Checkbox),
          24.0,
        ),
        (
          find.widgetWithText(SwitchListTile, 'Study reminders'),
          find.byType(Switch),
          52.0,
        ),
      ]) {
        final control = find.descendant(of: row, matching: face);
        final paintedEnd = tester.getCenter(control).dx + diameter / 2;
        expect(
          tester.getRect(row).right - paintedEnd,
          closeTo(16, 1),
          reason: row.toString(),
        );
        expect(tester.getSize(row).height, greaterThanOrEqualTo(48));
      }
      final standalone = find.byType(Radio<int>).first;
      for (final control in [standalone, radio]) {
        final scale = tester.widget<Transform>(
          find.ancestor(of: control, matching: find.byType(Transform)).first,
        );
        expect(scale.transform.getMaxScaleOnAxis() * 16, 26);
      }
    });
  }
}
