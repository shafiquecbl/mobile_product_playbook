import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../sample_value.dart';
import 'material_navigation.dart' show readingSessionDialog;

Widget inkSample(String name) => SampleValue(false, (
  context,
  selected,
  select,
) {
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  final overlay = WidgetStateProperty<Color?>.fromMap({
    WidgetState.pressed: colors.secondary.withValues(alpha: .18),
    WidgetState.focused: colors.secondary.withValues(alpha: .14),
    WidgetState.hovered: colors.secondary.withValues(alpha: .08),
  });
  final circle = name == 'InkResponse';
  final shape = ThemeGeometry.of(context)
      .shapeOr(circle ? const CircleBorder() : AppRadius.r16Shape);
  void openLesson() =>
      showDialog<void>(context: context, builder: readingSessionDialog);
  final child = switch (name) {
    'InkResponse' => Semantics(
      button: true,
      toggled: selected,
      label: 'Bookmark lesson',
      child: InkResponse(
        highlightShape: ThemeGeometry.of(context).radius == null
            ? BoxShape.circle
            : BoxShape.rectangle,
        customBorder: ThemeGeometry.of(context).radius == null ? null : shape,
        overlayColor: overlay,
        onTap: () => select(!selected),
        child: SizedBox.square(
          dimension: 52,
          child: Icon(
            selected ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          ),
        ),
      ),
    ),
    'TableRowInkWell' => Table(
      children: [
        TableRow(
          children: [
            Semantics(
              button: true,
              selected: selected,
              child: TableRowInkWell(
                overlayColor: overlay,
                onTap: () => select(!selected),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 52),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'Field notes',
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 28,
                        child: VerticalDivider(
                          width: 1,
                          color: colors.onSecondaryContainer.withValues(
                            alpha: .19,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          '12 pages',
                          style: theme.textTheme.labelLarge,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
    _ => InkWell(
      customBorder: shape,
      overlayColor: overlay,
      onTap: openLesson,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            const Icon(Icons.menu_book_outlined),
            const SizedBox(width: 12),
            Expanded(
              child: Text('Open lesson', style: theme.textTheme.titleSmall),
            ),
          ],
        ),
      ),
    ),
  };
  final surface = Material(
    shape: shape,
    clipBehavior: Clip.antiAlias,
    color: colors.secondaryContainer,
    child: Ink(
      color: selected
          ? colors.secondary.withValues(alpha: .12)
          : Colors.transparent,
      child: child,
    ),
  );
  return circle
      ? Align(alignment: AlignmentDirectional.centerStart, child: surface)
      : surface;
});

Widget landscapeTiles(BuildContext context) {
  final theme = Theme.of(context);
  final foreground = theme.extension<AppMediaColors>()?.onScrim ?? Colors.white;
  return Row(
    spacing: 8,
    children: [
      for (final name in ['Highlands', 'Coast'])
        Expanded(
          child: AspectRatio(
            aspectRatio: .82,
            child: Material(
              shape: ThemeGeometry.of(context).shapeOr(AppRadius.r16Shape),
              clipBehavior: Clip.antiAlias,
              child: GridTile(
                footer: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        theme.colorScheme.scrim.withValues(alpha: .85),
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: GridTileBar(
                      title: Text(
                        name,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: foreground,
                        ),
                      ),
                      trailing: SampleValue(
                        false,
                        (_, saved, change) => IconButton(
                          style: AppMaterialTheme.plainIconButtonStyle()
                              .copyWith(
                                foregroundColor: WidgetStatePropertyAll(
                                  foreground,
                                ),
                              ),
                          tooltip: saved ? 'Unsave $name' : 'Save $name',
                          icon: Icon(
                            saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                          ),
                          onPressed: () => change(!saved),
                        ),
                      ),
                    ),
                  ),
                ),
                child: Image.asset(
                  'assets/${name.toLowerCase()}.jpg',
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
