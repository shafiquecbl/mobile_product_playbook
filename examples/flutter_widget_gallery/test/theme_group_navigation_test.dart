import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:flutter_widget_gallery/review_section.dart';
import 'package:flutter_widget_gallery/specimen.dart';
import 'package:flutter_widget_gallery/widget_sample.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final strip = find.byKey(const ValueKey('theme-group-tabs'));
  final page = find.byKey(const PageStorageKey('theme-preview-scroll'));

  Future<void> tab(WidgetTester tester, String label) async {
    final target = find.descendant(of: strip, matching: find.text(label));
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  String active(WidgetTester tester) {
    final bar = tester.widget<TabBar>(strip);
    return (bar.tabs[bar.controller!.index] as Tab).text!;
  }

  testWidgets('Late tab taps win and reduced motion jumps on a narrow phone', (
    t,
  ) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 720);
    addTearDown(t.view.reset);
    await t.pumpWidget(const WidgetGallery());
    await t.pumpAndSettle();
    Finder target(String name) =>
        find.descendant(of: strip, matching: find.text(name));
    await t.tap(target('Selection'));
    await t.pump(const Duration(milliseconds: 32));
    await t.ensureVisible(target('Inputs'));
    await t.tap(target('Inputs'));
    await t.pumpAndSettle();
    expect(active(t), 'Inputs');

    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await t.pump();
    await t.ensureVisible(target('Pickers'));
    await t.tap(target('Pickers'));
    await t.pump();
    final controller = t.widget<SingleChildScrollView>(page).controller!;
    expect(controller.position.isScrollingNotifier.value, isFalse);
    expect(active(t), 'Pickers');
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'Group tabs, real scroll and theme inheritance in ${brightness.name}',
      (t) async {
        t.view.devicePixelRatio = 1;
        t.view.physicalSize = const Size(390, 844);
        t.platformDispatcher.platformBrightnessTestValue = brightness;
        addTearDown(t.view.reset);
        addTearDown(t.platformDispatcher.clearPlatformBrightnessTestValue);
        await t.pumpWidget(const WidgetGallery());
        await t.pumpAndSettle();
        expect(active(t), 'Buttons');
        final stripTop = t.getTopLeft(strip).dy;
        await tab(t, 'Selection');
        final selectionHeading = find
            .descendant(
              of: find.byWidgetPredicate(
                (w) => w is ReviewSection && w.title == 'Selection',
              ),
              matching: find.text('Selection'),
            )
            .first;
        expect(
          t.getTopLeft(selectionHeading).dy,
          closeTo(t.getTopLeft(page).dy + 12, 1),
        );
        // Drive the outer viewport from its clear left gutter, outside nested specimens.
        await t.dragFrom(
          t.getTopLeft(page) + const Offset(4, 90),
          const Offset(0, 220),
        );
        await t.pumpAndSettle();
        expect(active(t), 'Buttons');
        expect(t.getTopLeft(strip).dy, stripTop);
        final last = (t.widget<TabBar>(strip).tabs.last as Tab).text!;
        await tab(t, last);
        expect(active(t), last);

        await t.tap(
          find.byTooltip(
            brightness == Brightness.light
                ? 'Switch to dark mode'
                : 'Switch to light mode',
          ),
        );
        await t.pumpAndSettle();
        expect(active(t), last);
        await tab(t, 'Buttons');
        final button = t
            .widgetList<FilledButton>(find.byType(FilledButton))
            .first;
        expect(button.style, isNull);
        expect(
          Theme.of(t.element(strip)).brightness,
          brightness == Brightness.light ? Brightness.dark : Brightness.light,
        );
        final sampleNames = t
            .widgetList<WidgetSample>(find.byType(WidgetSample))
            .map((s) => s.constructor)
            .join(' ');
        final names = RegExp(r'[A-Za-z][A-Za-z0-9]*')
            .allMatches(sampleNames)
            .map((m) => m.group(0))
            .toSet();
        final materialNames = specimens
            .where((s) => s.sdkLibrary == SdkLibrary.material)
            .map((s) => s.name)
            .toSet();
        expect(
          materialNames.difference(names),
          isEmpty,
          reason: 'Every Material specimen has a named example',
        );
      },
    );
  }
}
