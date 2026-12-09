import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:flutter_widget_gallery/specimen.dart';
import 'package:flutter_widget_gallery/specimen_page.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final radius in <double?>[null, 8, 4, 0]) {
    for (final brightness in Brightness.values) {
      testWidgets(
        'Material catalogue mounts at radius $radius in ${brightness.name}',
        (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(390, 800);
          addTearDown(tester.view.reset);
          final settings = ThemeSettings(radius: radius);
          final theme = brightness == Brightness.light
              ? AppMaterialTheme.light(settings: settings)
              : AppMaterialTheme.dark(settings: settings);
          for (final item in specimens.where(
            (item) => item.sdkLibrary == SdkLibrary.material,
          )) {
            await tester.pumpWidget(
              MaterialApp(
                theme: theme,
                home: SpecimenPage(
                  key: ValueKey(item.name),
                  item: item,
                  onThemeChanged: (_) {},
                ),
              ),
            );
            await tester.pump(const Duration(milliseconds: 60));
            expect(tester.takeException(), isNull, reason: item.name);
          }
        },
      );
    }
  }
}
