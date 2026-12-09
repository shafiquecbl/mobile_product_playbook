import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Custom popup ink and selected row share the panel radius', (
    tester,
  ) async {
    final theme = AppMaterialTheme.dark(settings: ThemeSettings(radius: 4));
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
    );
    final specimen = specimens.singleWhere(
      (s) => s.name == 'CheckedPopupMenuItem',
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(child: Builder(builder: specimen.build)),
        ),
      ),
    );
    final trigger = find.byType(PopupMenuButton<bool>);
    expect(
      tester.widget<PopupMenuButton<bool>>(trigger).clipBehavior,
      Clip.antiAlias,
    );
    await tester.tap(trigger);
    await tester.pumpAndSettle();
    final selected = find.text('Show notes');
    final panels = tester.widgetList<Material>(
      find.ancestor(of: selected, matching: find.byType(Material)),
    );
    expect(panels.first.shape, shape);
    expect(panels.first.color, theme.colorScheme.secondaryContainer);
    expect(
      panels
          .where((m) => m.clipBehavior == Clip.antiAlias && m.shape == shape)
          .length,
      greaterThanOrEqualTo(2),
    );
    await tester.tap(selected);
    await tester.pumpAndSettle();
    expect(find.text('Book notes hidden'), findsOneWidget);
  });
}
