import 'dart:io';

import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';

/// Run from this package after Flutter pub get, with the Flutter SDK root as
/// the argument. Export namespaces resolve show/hide, conditional exports and
/// transitive re-exports. The analyzer resolves inheritance across libraries.
Future<void> main(List<String> arguments) async {
  if (arguments.length != 1) {
    throw ArgumentError(
      'Pass the root of the same Flutter SDK used for pub get.',
    );
  }
  final sdk = Directory(arguments.single).resolveSymbolicLinksSync();
  final dartSdk = '$sdk/bin/cache/dart-sdk';
  final file = File('bin/inventory.dart').absolute.path;
  final contexts = AnalysisContextCollection(
    includedPaths: [file],
    sdkPath: dartSdk,
  );
  final session = contexts.contextFor(file).currentSession;
  final namespaces = <String, Set<String>>{};
  final kinds = <String, String>{};
  final sources = <String, String>{};
  final publicLibraries = Directory('$sdk/packages/flutter/lib')
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));
  for (final file in publicLibraries) {
    final library = file.uri.pathSegments.last;
    final result = await session.getLibraryByUri('package:flutter/$library');
    if (result is! LibraryElementResult) {
      throw StateError('Cannot resolve $library: $result');
    }
    for (final entry in result.element.exportNamespace.definedNames2.entries) {
      final element = entry.value;
      final nominal = switch (element) {
        ClassElement c => c,
        TypeAliasElement alias when alias.aliasedType is InterfaceType =>
          (alias.aliasedType as InterfaceType).element,
        _ => null,
      };
      if (nominal is! ClassElement) continue;
      bool isWidget(ClassElement c) =>
          c.name == 'Widget' &&
          c.library.uri.toString() ==
              'package:flutter/src/widgets/framework.dart';
      if (!isWidget(nominal) &&
          !nominal.allSupertypes.any(
            (t) =>
                t.element is ClassElement &&
                isWidget(t.element as ClassElement),
          )) {
        continue;
      }
      final name = entry.key;
      namespaces.putIfAbsent(name, () => {}).add(library);
      final namedConstructors = nominal.constructors.where((c) => c.isPublic);
      kinds[name] = element is TypeAliasElement
          ? 'alias'
          : nominal.isAbstract && !namedConstructors.any((c) => c.isFactory)
          ? 'abstract'
          : namedConstructors.isEmpty
          ? 'private construction'
          : 'constructible';
      sources[name] = element.library!.uri.toString().replaceFirst(
        'package:flutter/',
        '',
      );
    }
  }
  stdout.writeln('widget\tlibraries\tkind\tsource');
  for (final name in namespaces.keys.toList()..sort()) {
    final libs = (namespaces[name]!.toList()..sort()).join(',');
    stdout.writeln('$name\t$libs\t${kinds[name]}\t${sources[name]}');
  }
  await contexts.dispose();
}
