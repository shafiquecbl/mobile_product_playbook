import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';
import 'package:flutter_widget_gallery/folio/component_styles.dart';
import 'package:flutter_widget_gallery/review_section.dart';
import 'package:flutter_widget_gallery/specimen.dart';
import 'package:flutter_widget_gallery/theme_preview/controls.dart';
import 'package:flutter_widget_gallery/theme_preview/feedback.dart';
import 'package:flutter_widget_gallery/theme_preview/navigation.dart';
import 'package:flutter_widget_gallery/widget_sample.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

final groups = {...controlGroups, ...navigationGroups, ...feedbackGroups};
final evidence = Platform.environment['PRESET_REVIEW_DIR'];
const picture = ValueKey('preset-review-picture');

Future<void> capture(WidgetTester tester, String path) async {
  if (evidence == null) return;
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(picture),
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1.5);
    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('$evidence/$path.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes!.buffer.asUint8List());
    } finally {
      image.dispose();
    }
  });
  // runAsync forwards asynchronous image or file errors to the test binding.
  expect(tester.takeException(), isNull);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final family in manifest) {
      final loader = FontLoader(family['family'] as String);
      for (final font in family['fonts']) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });

  final reviewPreset = Platform.environment['PRESET_REVIEW_PRESET'];
  final reviewGroup = Platform.environment['PRESET_REVIEW_GROUP'];
  for (final preset in ThemePreset.values) {
    if (reviewPreset != null &&
        preset != ThemePreset.values.byName(reviewPreset))
      continue;
    for (final brightness in Brightness.values) {
      final mode = '${preset.name}-${brightness.name}';
      ThemeData theme() {
        final settings = ThemeSettings(preset: preset);
        final base = brightness == Brightness.light
            ? AppMaterialTheme.light(settings: settings)
            : AppMaterialTheme.dark(settings: settings);
        final override = Platform.environment['PRESET_REVIEW_FINISH'];
        if (override == null) return base;
        final styles = FolioStyles();
        for (final group in FolioGroup.values) {
          if (reviewGroup == null ||
              group == FolioGroup.values.byName(reviewGroup)) {
            styles.choose(group, FolioFinish.values.byName(override));
          }
        }
        final themed = styles.apply(base);
        styles.dispose();
        return themed;
      }

      testWidgets('$mode covers the entire grouped Material inventory', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(402, 874);
        addTearDown(tester.view.reset);
        final constructors = <String>{};
        final results = <Map<String, Object>>[];
        final data = theme();
        for (final group in groups.entries) {
          final fileName = group.key.toLowerCase().replaceAll(' ', '-');
          final body = ReviewSection(
            group.key,
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: group.value,
            ),
          );
          await tester.pumpWidget(
            MaterialApp(
              theme: data,
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                body: SingleChildScrollView(
                  child: RepaintBoundary(
                    key: picture,
                    child: Material(
                      color: data.scaffoldBackgroundColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: body,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          if (group.key == 'Surfaces') {
            await tester.runAsync(
              () => precacheImage(
                const AssetImage('assets/highlands.jpg'),
                tester.element(find.byKey(picture)),
              ),
            );
            await tester.pump();
            expect(
              tester
                  .widgetList<RawImage>(find.byType(RawImage))
                  .any((w) => w.image != null),
              isTrue,
            );
          }
          final samples = tester
              .widgetList<WidgetSample>(find.byType(WidgetSample))
              .toList();
          expect(
            samples.map((s) => s.constructor),
            group.value.map((s) => s.constructor),
          );
          for (final sample in samples) {
            final node = find.byWidget(sample);
            expect(
              tester.getSize(node).height,
              greaterThan(20),
              reason: sample.constructor,
            );
            expect(Theme.of(tester.element(node)).brightness, brightness);
            constructors.addAll(
              RegExp(r'[A-Za-z][A-Za-z0-9]*')
                  .allMatches(sample.constructor)
                  .map((m) => m.group(0)!),
            );
          }
          expect(tester.takeException(), isNull, reason: '$mode ${group.key}');
          await capture(tester, '$mode/$fileName');
          results.add({
            'name': group.key,
            'image': '$fileName.png',
            'samples': samples.map((s) => s.constructor).toList(),
            if (evidence != null)
              'bounds': [
                for (final sample in samples)
                  [
                    (tester.getRect(find.byWidget(sample)).top -
                        tester.getRect(find.byKey(picture)).top),
                    tester.getSize(find.byWidget(sample)).height,
                  ],
              ],
          });
        }
        final inventory = specimens
            .where((s) => s.sdkLibrary == SdkLibrary.material)
            .map((s) => s.name)
            .toSet();
        expect(inventory.difference(constructors), isEmpty);
        if (evidence != null) {
          File('$evidence/$mode/groups.json').writeAsStringSync(
            const JsonEncoder.withIndent('  ').convert({
              'preset': preset.name,
              'brightness': brightness.name,
              'materialWidgets': inventory.length,
              'groups': results,
            }),
          );
        }
      });

      testWidgets('$mode buttons dispatch and chip variants change state', (
        tester,
      ) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = const Size(402, 874);
        addTearDown(tester.view.reset);
        final data = theme();
        Future<void> mount(WidgetSample sample) async {
          await tester.pumpWidget(
            MaterialApp(
              key: ValueKey(sample.constructor),
              theme: data,
              home: Scaffold(
                body: Padding(padding: const EdgeInsets.all(16), child: sample),
              ),
            ),
          );
          await tester.pumpAndSettle();
        }

        for (final sample in controlGroups['Buttons']!) {
          await mount(sample);
          final name = sample.constructor;
          if (name == 'ButtonBar') {
            await tester.tap(find.text('Apply'));
            await tester.pumpAndSettle();
            expect(find.text('Applied'), findsOneWidget);
          } else {
            final target = find.bySubtype<InkResponse>().hitTestable().first;
            await tester.tap(target);
            await tester.pumpAndSettle();
            if (name == 'IconButton.outlined') {
              expect(find.byTooltip('Remove bookmark'), findsOneWidget);
            } else {
              expect(find.text('$name pressed'), findsOneWidget, reason: name);
            }
          }
        }
        for (final sample in controlGroups['Selection']!) {
          final name = sample.constructor;
          if (name.startsWith('ChoiceChip')) {
            await mount(sample);
            await tester.tap(find.text('Week'));
            await tester.pumpAndSettle();
            expect(
              tester
                  .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Week'))
                  .selected,
              isTrue,
            );
            expect(
              tester
                  .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Day'))
                  .selected,
              isFalse,
            );
          }
          if (name.startsWith('FilterChip') ||
              name == 'InputChip' ||
              name == 'RawChip') {
            await mount(sample);
            final chip = find.byType(RawChip);
            await tester.tap(chip);
            await tester.pumpAndSettle();
            expect(tester.widget<RawChip>(chip).selected, isTrue, reason: name);
            await tester.tap(chip);
            await tester.pumpAndSettle();
            expect(
              tester.widget<RawChip>(chip).selected,
              isFalse,
              reason: name,
            );
          }
          if (name.startsWith('ActionChip')) {
            await mount(sample);
            await tester.tap(find.text('Create note'));
            await tester.pumpAndSettle();
            expect(find.text('$name pressed'), findsOneWidget);
          }
        }
      });

      testWidgets(
        '$mode exercises selected, expanded, focused and overlay states',
        (tester) async {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(402, 874);
          addTearDown(tester.view.reset);
          final data = theme();
          final states = <String>[];
          Future<void> show(String name) async {
            final sample = groups.values
                .expand((s) => s)
                .singleWhere((s) => s.constructor.split(' · ').first == name);
            await tester.pumpWidget(
              RepaintBoundary(
                key: picture,
                child: MaterialApp(
                  key: ValueKey(name),
                  theme: data,
                  debugShowCheckedModeBanner: false,
                  home: Scaffold(
                    body: SafeArea(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: sample,
                      ),
                    ),
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();
          }

          Future<void> tap(Finder target) async {
            await tester.tap(target);
            await tester.pumpAndSettle();
          }

          Future<void> save(String name) async {
            expect(tester.takeException(), isNull, reason: name);
            await capture(tester, '$mode/states/$name');
            states.add(name);
          }

          // Commands must open their real overlay and update or close on selection.
          for (final name in [
            'DropdownButton',
            'DropdownButtonFormField',
            'DropdownMenu',
            'DropdownMenuFormField',
          ]) {
            await show(name);
            if (name.contains('Menu')) {
              await tap(find.byType(TextField).first);
            } else {
              await tap(find.text('Name').hitTestable().first);
            }
            final choice = find.text('Date').hitTestable();
            expect(choice, findsWidgets, reason: name);
            await save(name);
            await tap(choice.last);
            expect(find.text('Name').hitTestable(), findsNothing);
          }
          await show('PopupMenuButton');
          await tap(find.byTooltip('Sort options'));
          expect(find.text('Reset sorting'), findsOneWidget);
          await save('popup-menu');
          await tap(find.text('Date').hitTestable().last);
          await tap(find.byTooltip('Sort options'));
          expect(
            tester
                .widgetList<CheckedPopupMenuItem<String>>(
                  find.bySubtype<CheckedPopupMenuItem<String>>(),
                )
                .singleWhere((item) => item.value == 'Date')
                .checked,
            isTrue,
          );
          await show('MenuAnchor');
          await tap(find.text('Open actions'));
          expect(find.text('Copy').hitTestable(), findsOneWidget);
          await save('anchored-menu');
          await tap(find.text('Copy'));
          expect(find.text('Copied'), findsOneWidget);
          await show('SubmenuButton');
          await tap(find.text('Organize'));
          await tap(find.text('Move to'));
          expect(find.text('Travel').hitTestable(), findsOneWidget);
          await save('nested-submenu');
          await tap(find.text('Travel'));
          expect(find.text('Moved to Travel'), findsOneWidget);

          await show('Autocomplete');
          await tester.enterText(find.byType(EditableText), 'Tra');
          await tester.pumpAndSettle();
          expect(find.text('Travel').hitTestable(), findsOneWidget);
          await save('autocomplete-options');
          await tap(find.text('Travel'));
          expect(
            tester
                .widget<EditableText>(find.byType(EditableText))
                .controller
                .text,
            'Travel',
          );
          await show('SearchAnchor.bar');
          await tap(find.byType(SearchBar));
          expect(find.text('Suggested notebooks'), findsOneWidget);
          await save('search-suggestions');
          final search = find.byType(EditableText).hitTestable().last;
          await tester.enterText(search, 'Tra');
          await tester.pumpAndSettle();
          expect(find.text('Results · 1'), findsOneWidget);
          final focusedEdge =
              data.inputDecorationTheme.focusedBorder!.borderSide;
          expect(focusedEdge.style, BorderStyle.solid);
          final searchFieldSurface = find.descendant(
            of: find
                .ancestor(of: search, matching: find.byType(SearchBar))
                .first,
            matching: find.byWidgetPredicate((widget) {
              if (widget is! DecoratedBox) return false;
              final decoration = widget.decoration;
              return decoration is ShapeDecoration &&
                  decoration.color == data.inputDecorationTheme.fillColor &&
                  decoration.shape is OutlinedBorder &&
                  (decoration.shape as OutlinedBorder).side == focusedEdge;
            }),
          );
          expect(searchFieldSurface, findsOneWidget);
          await save('search-results');
          await tester.enterText(search, 'No such notebook');
          await tester.pumpAndSettle();
          expect(find.text('No matching notebooks'), findsOneWidget);
          await save('search-empty');

          for (final entry in {
            'Dialog': ('Open dialog', 'Reading session'),
            'AlertDialog': ('Open alert dialog', 'End this session?'),
            'SimpleDialog': ('Choose a shelf · Library', 'Archive'),
            'AboutDialog': ('Open about dialog', 'Study library'),
            'BottomSheet': ('Open bottom sheet', 'Bottom sheet'),
            'MaterialBanner': ('Show banner', 'A new edition is ready.'),
            'SnackBar': ('Show snack bar', 'Changes saved'),
          }.entries) {
            await show(entry.key);
            await tap(find.text(entry.value.$1));
            expect(find.text(entry.value.$2), findsWidgets);
            await save(entry.key);
          }
          for (final entry in {
            'DatePickerDialog': DatePickerDialog,
            'DateRangePickerDialog': DateRangePickerDialog,
            'TimePickerDialog': TimePickerDialog,
          }.entries) {
            await show(entry.key);
            await tap(find.byType(OutlinedButton));
            expect(find.byType(entry.value), findsOneWidget);
            await save(entry.key);
          }
          await show('TextFormField');
          final input = find.byType(EditableText);
          await tester.enterText(input, 'Field notes');
          await tester.enterText(input, '');
          await tester.pumpAndSettle();
          expect(find.text('Enter a notebook name'), findsOneWidget);
          await save('focused-error');
          await show('FilterChip');
          await tap(find.text('Favorites'));
          expect(
            tester.widget<FilterChip>(find.byType(FilterChip)).selected,
            isTrue,
          );
          await save('selected-filter');
          await show('ListTile');
          await tap(find.text('Save to library'));
          expect(find.text('Saved'), findsOneWidget);
          final selectedRow = tester.element(find.text('Field notes'));
          final rowTheme = ListTileTheme.of(selectedRow);
          expect(rowTheme.selectedColor, data.colorScheme.onSecondaryContainer);
          expect(
            rowTheme.selectedTileColor,
            data.colorScheme.secondaryContainer,
          );
          await save('selected-list-row');
          await show('ExpansionTile');
          await tap(find.text('Notebook'));
          expect(find.text('Sketches').hitTestable(), findsOneWidget);
          await save('expanded-tile');
          await show('PaginatedDataTable');
          await tap(find.byTooltip('Next page'));
          expect(find.text('Journal').hitTestable(), findsOneWidget);
          await save('table-next-page');
          await show('DesktopTextSelectionToolbar');
          await tap(find.text('Uppercase'));
          expect(find.text('FIELD NOTES', findRichText: true), findsOneWidget);
          await save('editing-toolbar');
          await show('AppBar');
          await tap(find.byType(DrawerButton));
          expect(find.text('Collections').hitTestable(), findsOneWidget);
          await save('drawer');
          await tap(find.text('Saved'));
          expect(find.text('Saved').hitTestable(), findsOneWidget);
          await show('TabBar.secondary');
          await tap(find.text('Saved'));
          expect(find.text('Saved notes').hitTestable(), findsOneWidget);
          await save('secondary-tab');
          await show('SegmentedButton');
          await tap(find.text('Week'));
          expect(
            tester
                .widget<SegmentedButton<String>>(
                  find.bySubtype<SegmentedButton<String>>().first,
                )
                .selected,
            {'Week'},
          );
          await save('segmented-selection');
          await show('CheckboxListTile');
          await tap(find.text('Include archived'));
          expect(
            tester
                .widget<CheckboxListTile>(
                  find.bySubtype<CheckboxListTile>().first,
                )
                .value,
            isFalse,
          );
          await save('checkbox-row-off');
          await show('RadioListTile');
          await tap(find.text('Week'));
          expect(
            tester
                .widget<RadioGroup<String>>(find.byType(RadioGroup<String>))
                .groupValue,
            'Week',
          );
          await save('radio-row-on');
          await show('SwitchListTile');
          await tap(find.text('Send reminders'));
          expect(
            tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
            isTrue,
          );
          await save('switch-row-on');
          await show('IconButton.outlined');
          await tap(find.byTooltip('Bookmark'));
          expect(find.byIcon(Icons.bookmark), findsOneWidget);
          await save('bookmarked-icon');
          await show('Tooltip');
          await tester.longPress(find.byIcon(Icons.bookmark_outline));
          await tester.pump(const Duration(milliseconds: 180));
          expect(find.text('Bookmark'), findsOneWidget);
          await save('tooltip-open');
          await show('MergeableMaterial');
          await tap(find.text('Separate sections'));
          expect(find.text('Merge sections'), findsOneWidget);
          await save('separated-sections');
          await show('Stepper');
          await tap(find.text('Continue').hitTestable().first);
          expect(find.text('Ready to save').hitTestable(), findsOneWidget);
          await save('stepper-next');
          await show('DataTable');
          await tap(find.text('Notebook'));
          expect(
            tester.widget<DataTable>(find.byType(DataTable)).sortAscending,
            isFalse,
          );
          await save('sorted-table');
          await show('RangeSlider');
          final range = find.byType(RangeSlider);
          final box = tester.getRect(range);
          final gesture = await tester.startGesture(
            Offset(box.left + box.width * .25, box.center.dy),
          );
          await gesture.moveBy(Offset(box.width * .12, 0));
          await tester.pump(const Duration(milliseconds: 300));
          final heldSlider = tester.widget<RangeSlider>(range);
          expect(heldSlider.values.start, greaterThan(.25));
          expect(
            heldSlider.labels!.start,
            '${(heldSlider.values.start * 100).round()}%',
          );
          expect(heldSlider.labels!.end, '75%');
          expect(heldSlider.divisions, isPositive);
          await tester.pump(const Duration(milliseconds: 300));
          await save('range-drag');
          await gesture.up();
          await tester.pumpAndSettle();
          await show('Scrollbar');
          final list = find.byType(ListView);
          await tester.fling(list, const Offset(0, 320), 1500);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 200));
          await save('refreshing');
          await tester.pump(const Duration(milliseconds: 800));
          await tester.pumpAndSettle();
          expect(find.text('Refresh count: 1'), findsOneWidget);
          if (evidence != null) {
            File('$evidence/$mode/states.json')
                .writeAsStringSync(jsonEncode(states));
          }
        },
      );
    }
  }
}
