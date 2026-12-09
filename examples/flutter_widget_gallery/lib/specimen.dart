import 'package:flutter/widgets.dart';

enum SdkLibrary {
  material('Material'),
  cupertino('Cupertino'),
  widgets('Widgets');

  const SdkLibrary(this.label);
  final String label;
}

class Specimen {
  const Specimen(this.name, this.sdkLibrary, this.family, this.build);
  final String name;
  final SdkLibrary sdkLibrary;
  final String family;
  final WidgetBuilder build;
}
