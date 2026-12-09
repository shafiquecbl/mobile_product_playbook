import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

// TabBarThemeData is shared by both constructors. The track and indicator
// inset are composed here because the SDK has no theme slots for them.
Widget tabBarSample(
  BuildContext context,
  List<String> labels, {
  bool secondary = false,
}) {
  final theme = Theme.of(context);
  const inset = EdgeInsets.all(4);
  final tabs = [
    for (final label in labels) Tab(text: label, height: secondary ? 46 : 50),
  ];
  final bar = secondary
      ? TabBarTheme(
          data: AppMaterialTheme.secondaryTabs(theme),
          child: TabBar.secondary(indicatorPadding: inset, tabs: tabs),
        )
      : TabBar(indicatorPadding: inset, tabs: tabs);
  return DecoratedBox(
    decoration: ShapeDecoration(
      color: theme.cardColor,
      shape: ThemeGeometry.of(context).shapeOr(const StadiumBorder()),
    ),
    child: bar,
  );
}
