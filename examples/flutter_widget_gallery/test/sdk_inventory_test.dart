import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_gallery/catalogue_page.dart';

void main() {
  test('each public widget has one gallery lookup key', () {
    final names = specimens.map((entry) => entry.name).toList()..sort();
    expect(names, isNotEmpty);
    expect(names.toSet(), hasLength(names.length));
    final destination = Platform.environment['WIDGET_GALLERY_REGISTRY'];
    if (destination != null) {
      File(destination).writeAsStringSync(jsonEncode(names));
    }
  });
}
