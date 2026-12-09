# Flutter widget coverage audit

3 December 2026. The inspected framework was Flutter 3.50.1, Dart 3.14.0, revision `ae9b586f34a8443573f82ef57c3bf914a908cbf7`. The analyzer resolved the exported namespaces of all 13 public top-level Dart libraries in `packages/flutter/lib`. It identified 577 public classes that are or inherit Flutter’s Widget. Of these, 543 have public construction, 33 are abstract without public factory construction, and one has private construction. Re-exports count once per name. The TSV records each exporting library and the defining source. See the [widget-by-widget inventory](../widget-coverage.tsv) and the [runnable gallery](../../../../examples/flutter_widget_gallery/README.md).

The unit is an exported framework class. Constructors such as `Card.outlined` belong to their class. Functions such as `showDatePicker`, route objects, painting APIs, native operating system UI, third-party widgets, test harness packages, and applications bundled with the SDK have different roles. The gallery includes common constructor variations within a selection of its specimens. The analyzer used the SDK's VM library resolution; platform-conditional implementations of the same public widget share an entry.

## Reading the results

198 names open live, searchable specimens, comprising 131 Material, 49 Cupertino and 18 base widgets. Closely related components can open the same composed scene. A desktop toolbar displayed in the gallery uses Flutter's desktop control. Physical desktop pointer or operating system behavior needs its own device review. The gallery registry comes from the running Dart code. A widget test checks that the names are unique. A separate catalogue mount test and the editable menu action tests exercise different aspects of the app.

The remaining rows comprise 170 infrastructure widgets, 73 layout helpers, 56 behavior widgets, 26 painting helpers, 11 platform-host types, 9 developer or diagnostic widgets, and 34 abstract or privately constructed types. Each row carries its disposition and rationale. `Flexible` controls child layout. `AnimatedSwitcher` changes between supplied children. Both belong in the audit. The gallery shows recognizable controls, visible content and meaningful scroll or editing surfaces. Paint, layout and motion helpers can be used within those scenes. [Flexible](https://api.flutter.dev/flutter/widgets/Flexible-class.html) · [AnimatedSwitcher](https://api.flutter.dev/flutter/widgets/AnimatedSwitcher-class.html)

## Reproduce

Use the pinned SDK to run the following commands from the repository root. Set FLUTTER_SDK to its absolute path. Both tools use the same SDK so type resolution matches the app.

```sh
repo_root="$PWD"
cd .agent/research/design-program/sdk-audit
"$FLUTTER_SDK/bin/flutter" pub get
"$FLUTTER_SDK/bin/dart" run bin/inventory.dart "$FLUTTER_SDK" > /tmp/playbook-widget-symbols.tsv
cd "$repo_root/examples/flutter_widget_gallery"
"$FLUTTER_SDK/bin/flutter" pub get
WIDGET_GALLERY_REGISTRY=/tmp/playbook-gallery-registry.json "$FLUTTER_SDK/bin/flutter" test test/sdk_inventory_test.dart
cd "$repo_root/.agent/research/design-program/sdk-audit"
python3 reconcile.py /tmp/playbook-widget-symbols.tsv /tmp/playbook-gallery-registry.json ../widget-coverage.tsv
```

For an SDK change, review the name and source diff and exercise affected specimens. The reconciliation script reports unrepresented eligible classes under `pending visible`. Review newly introduced types individually because compositional helpers and visible controls serve different purposes.
