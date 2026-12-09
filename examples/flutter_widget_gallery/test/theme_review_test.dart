import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/main.dart';
import 'package:flutter_widget_gallery/catalog/study_app_info.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:flutter_widget_gallery/widget_sample.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:flutter_widget_gallery/specimen.dart';

void main() {
  testWidgets('Range calendar fills a phone with system insets', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(402, 874);
    tester.view.padding = const FakeViewPadding(top: 59, bottom: 34);
    tester.view.viewPadding = const FakeViewPadding(top: 59, bottom: 34);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const WidgetGallery());
    await tester.tap(find.byTooltip('Gallery options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Approved compositions'));
    await tester.pumpAndSettle();
    final trigger = find.widgetWithText(OutlinedButton, 'Date range').first;
    await tester.ensureVisible(trigger);
    await tester.tap(trigger);
    await tester.pumpAndSettle();
    final surface = find
        .descendant(
          of: find.byType(DateRangePickerDialog),
          matching: find.byWidgetPredicate(
            (w) => w is Material && w.type == MaterialType.card,
          ),
        )
        .first;
    expect(tester.getRect(surface), const Rect.fromLTWH(0, 0, 402, 874));
    expect(
      tester
          .getTopLeft(
            find.descendant(
              of: find.byType(DateRangePickerDialog),
              matching: find.byType(CloseButton),
            ),
          )
          .dy,
      greaterThanOrEqualTo(59),
    );
    await tester.tap(
      find.descendant(
        of: find.byType(DateRangePickerDialog),
        matching: find.text('Save'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(DateRangePickerDialog), findsNothing);
  });

  testWidgets('Button inventory, section navigation and local interactions', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const WidgetGallery());
    await tester.tap(find.byTooltip('Gallery options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Approved compositions'));
    await tester.pumpAndSettle();
    final labels = tester
        .widgetList<WidgetSample>(find.byType(WidgetSample))
        .map((w) => w.constructor)
        .toSet();
    final expected = specimens
        .where(
          (s) =>
              s.sdkLibrary == SdkLibrary.material &&
              (s.name.endsWith('Button') ||
                  s.name == 'ToggleButtons' ||
                  s.name == 'DropdownButtonFormField'),
        )
        .map((s) => s.name);
    expect(labels, containsAll(expected));
    expect(
      labels,
      containsAll([
        'FilledButton.tonalIcon',
        'IconButton.filledTonal',
        'FloatingActionButton.large',
      ]),
    );
    expect(find.text('DesktopTextSelectionToolbarButton.text'), findsOneWidget);
    Future<void> jump(String group) async {
      await tester.tap(find.byTooltip('Jump to group'));
      await tester.pumpAndSettle();
      final item = find.widgetWithText(PopupMenuItem<String>, group);
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
    }

    await jump('Floating actions');
    await tester.tap(find.byTooltip('Add item').first);
    await tester.pumpAndSettle();
    expect(find.text('Items added · 1'), findsOneWidget);
    await jump('Navigation buttons');
    await tester.tap(find.byType(DrawerButton).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('Navigation drawer'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(Drawer),
        matching: find.byType(CloseButton),
      ),
    );
    await tester.pumpAndSettle();
    await jump('Text editing buttons');
    await tester.tap(find.text('Change case').first);
    await tester.pumpAndSettle();
    expect(find.text('Edit this EXAMPLE', findRichText: true), findsWidgets);
    await jump('Submenu');
    await tester.tap(find.text('Sort by name'));
    await tester.pumpAndSettle();
    final nameItem = find.widgetWithText(MenuItemButton, 'Name').last;
    final menuMaterials = find.ancestor(
      of: nameItem,
      matching: find.byType(Material),
    );
    final panel = tester.getRect(menuMaterials.first);
    final option = tester.getRect(nameItem);
    expect(option.left - panel.left, closeTo(option.top - panel.top, .1));
    expect(panel.right - option.right, closeTo(option.top - panel.top, .1));
    await tester.tap(find.widgetWithText(MenuItemButton, 'Date').last);
    await tester.pumpAndSettle();
    expect(find.text('Sort by date'), findsOneWidget);
    await jump('Menus and dropdowns');
    await tester.tap(find.byTooltip('Sort options'));
    await tester.pumpAndSettle();
    final selected = find.widgetWithText(PopupMenuItem<String>, 'Date');
    expect(
      find.descendant(of: selected, matching: find.byIcon(Icons.check_rounded)),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(PopupMenuItem<String>, 'Name'));
    await tester.pumpAndSettle();
    await jump('Submenu');
    expect(find.text('Sort by name'), findsOneWidget);
  });
  testWidgets('About actions stack at large text and keep matching sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 720);
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppMaterialTheme.light(),
        home: Scaffold(body: Builder(builder: studyAppInfo)),
      ),
    );
    await tester.tap(find.text('About this app'));
    await tester.pumpAndSettle();
    final close = find.widgetWithText(FilledButton, 'Close');
    final licenses = find.widgetWithText(FilledButton, 'View licenses');
    expect(tester.getSize(close), tester.getSize(licenses));
    expect(
      tester.getTopLeft(close).dy,
      greaterThan(tester.getBottomLeft(licenses).dy),
    );
  });

  for (final dark in [false, true]) {
    testWidgets(
      'Review dialogs and live title in ${dark ? 'dark' : 'light'} mode',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(390, 844);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.view.resetPhysicalSize);
        await tester.pumpWidget(const WidgetGallery());
        await tester.tap(find.byTooltip('Gallery options'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Approved compositions'));
        await tester.pumpAndSettle();
        if (dark) {
          await tester.tap(find.byTooltip('Switch to dark mode'));
          await tester.pumpAndSettle();
        }
        final nameField = find.byWidgetPredicate(
          (w) =>
              w is TextField && w.decoration?.hintText == 'Name your study set',
        );
        final theme = Theme.of(tester.element(nameField));
        expect(theme.cardTheme.elevation, 0);
        expect(
          theme.scaffoldBackgroundColor,
          dark ? const Color(0xFF151917) : const Color(0xFFF6F6F7),
        );
        expect(
          theme.textTheme.titleLarge!.fontFamily,
          'packages/soft_ui_flutter/Poppins',
        );
        Future<void> tapVisible(Finder finder) async {
          await tester.ensureVisible(finder);
          await tester.pumpAndSettle();
          await tester.tap(finder);
          await tester.pumpAndSettle();
        }

        for (final (trigger, secondary, primary) in [
          ('Alert', 'Cancel', 'End session'),
          ('About', 'Close', 'View licenses'),
          ('About this app', 'Close', 'View licenses'),
          ('Date', 'Cancel', 'OK'),
          ('Time', 'Cancel', 'OK'),
        ]) {
          await tapVisible(find.text(trigger).first);
          final dialog = find.byType(Dialog);
          Finder button(String label) => find.ancestor(
            of: find.descendant(of: dialog, matching: find.text(label)),
            matching: find.bySubtype<ButtonStyleButton>(),
          );
          final cancel = button(secondary);
          final confirm = button(primary);
          expect(tester.getSize(cancel), tester.getSize(confirm));
          await tester.tap(cancel);
          await tester.pumpAndSettle();
        }

        final filledSample = find.widgetWithText(WidgetSample, 'FilledButton');
        expect(
          find.descendant(
            of: filledSample,
            matching: find.byType(FilledButton),
          ),
          findsOneWidget,
        );
        await tapVisible(find.text('View set details'));
        expect(find.byType(Dialog), findsOneWidget);
        await tapVisible(find.text('Got it'));
        await tester.ensureVisible(find.text('Try loading'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Try loading'));
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.text('Loading preview'), findsOneWidget);
        await tester.pump(const Duration(milliseconds: 1500));
        await tester.pumpAndSettle();
        expect(find.text('Try loading'), findsOneWidget);
        await tapVisible(find.widgetWithText(ChoiceChip, 'Detailed'));
        expect(
          tester
              .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Detailed'))
              .selected,
          isTrue,
        );
        await tapVisible(find.byTooltip('Calculator mode'));
        await tapVisible(find.widgetWithText(PopupMenuItem<String>, 'Basic'));
        expect(find.text('Basic'), findsOneWidget);
        await tapVisible(find.text('Include hints'));
        expect(
          tester
              .widget<CheckboxListTile>(
                find.widgetWithText(CheckboxListTile, 'Include hints'),
              )
              .value,
          isTrue,
        );
        await tapVisible(find.text('Save to history'));
        await tapVisible(
          find.byTooltip(dark ? 'Switch to light mode' : 'Switch to dark mode'),
        );
        expect(
          tester
              .widget<SwitchListTile>(
                find.widgetWithText(SwitchListTile, 'Save to history'),
              )
              .value,
          isTrue,
        );
        await tapVisible(
          find.byTooltip(dark ? 'Switch to dark mode' : 'Switch to light mode'),
        );
        await tapVisible(find.byTooltip('Edit set name'));
        await tester.enterText(nameField, 'Geometry');
        await tester.pump();
        expect(find.text('Geometry'), findsNWidgets(2));
        for (final (trigger, action) in [
          ('Information', 'Got it'),
          ('Error', 'Back to editing'),
          ('Warning', 'Keep editing'),
          ('Warning', 'Reset name'),
        ]) {
          await tapVisible(find.text(trigger));
          await tester.pumpAndSettle();
          expect(find.byType(Dialog), findsOneWidget);
          if (trigger == 'Warning') {
            final cancel = find.text('Keep editing');
            expect(
              tester.getSize(find.widgetWithText(FilledButton, 'Keep editing')),
              tester.getSize(find.widgetWithText(FilledButton, 'Reset name')),
            );
            expect(
              find.ancestor(of: cancel, matching: find.byType(FilledButton)),
              findsOneWidget,
            );
            final face = tester.widget<Material>(
              find.ancestor(of: cancel, matching: find.byType(Material)).first,
            );
            expect(face.color, theme.colorScheme.surface);
          }
          await tester.tap(
            find.descendant(
              of: find.byType(Dialog),
              matching: find.text(action),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.byType(Dialog), findsNothing);
          expect(
            find.text(
              action == 'Reset name' ? 'Algebra essentials' : 'Geometry',
            ),
            findsNWidgets(2),
          );
        }
      },
    );
  }
}
