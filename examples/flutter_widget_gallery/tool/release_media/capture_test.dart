// Render the release artwork from the same package as the interactive gallery.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'release_specimens.dart';

void main() {
  final output = Platform.environment['WIDGET_CAPTURE_DIR'];
  testWidgets('render themed components for the release banner', (
    tester,
  ) async {
    for (final (family, paths) in [
      (
        'packages/soft_ui_flutter/Poppins',
        [
          for (final weight in [400, 500, 600, 700])
            'packages/soft_ui_flutter/assets/fonts/$weight.ttf',
        ],
      ),
      ('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']),
    ]) {
      final loader = FontLoader(family);
      for (final path in paths) {
        loader.addFont(rootBundle.load(path));
      }
      await loader.load();
    }
    final outputDir = Directory(output!);
    outputDir.createSync(recursive: true);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final scene in Scene.values) {
      tester.view.physicalSize = Size(380, scene.height);
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: MaterialApp(
            theme: scene.dark
                ? SoftSurfaceTheme.dark()
                : SoftSurfaceTheme.light(),
            debugShowCheckedModeBanner: false,
            home: ReleaseSpecimen(scene),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final trigger = switch (scene) {
        Scene.dialog => find.text('Review changes'),
        Scene.feedback => find.text('Sync status'),
        Scene.popup => find.byTooltip('Sort sessions'),
        Scene.submenu => find.text('Export as'),
        Scene.dropdown => find.byType(DropdownButton<int>),
        _ => null,
      };
      if (trigger != null) {
        await tester.tap(trigger);
        await tester.pumpAndSettle();
      }
      switch (scene) {
        case Scene.dialog:
          expect(find.text('Keep editing'), findsOneWidget);
          expect(find.text('Discard'), findsOneWidget);
        case Scene.dropdown:
          expect(find.text('Printed Matter').hitTestable(), findsWidgets);
        case Scene.popup:
          expect(find.text('Oldest first').hitTestable(), findsOneWidget);
        case Scene.submenu:
          expect(find.text('Audio file').hitTestable(), findsOneWidget);
        case Scene.feedback:
          expect(find.text('Undo'), findsOneWidget);
          expect(find.text('Dismiss'), findsOneWidget);
        default:
          break;
      }
      expect(tester.takeException(), isNull, reason: scene.name);
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('${outputDir.path}/${scene.name}.png')
            .writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    }
  }, skip: output == null);
}
