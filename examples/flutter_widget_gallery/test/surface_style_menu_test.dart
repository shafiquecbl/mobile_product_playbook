import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:soft_ui_flutter/material.dart';

void main() {
  testWidgets('Preset changes preserve Work state and travel to the gallery', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const WidgetGallery(startInFolio: true));
    await tester.pumpAndSettle();

    Future<void> choose(Finder trigger, String label) async {
      await tester.tap(trigger);
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    ThemeData theme() => Theme.of(tester.element(find.byType(Scaffold).last));
    final outlined = theme();
    await choose(find.byTooltip('Activity period'), 'Last week');
    await choose(find.byTooltip('Choose theme preset'), 'Tonal');
    expect(find.text('68%'), findsOneWidget);
    expect(theme().scaffoldBackgroundColor, outlined.scaffoldBackgroundColor);
    expect(theme().cardTheme.color, isNot(outlined.cardTheme.color));
    final tonalCard = theme().cardTheme.color;
    await choose(find.byTooltip('Choose theme preset'), 'Widget gallery');
    expect(find.text('Theme review'), findsOneWidget);
    expect(theme().cardTheme.color, tonalCard);
    await choose(find.byTooltip('Choose theme preset'), 'Soft Surface');
    expect(
      theme().scaffoldBackgroundColor,
      isNot(outlined.scaffoldBackgroundColor),
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('68%'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
