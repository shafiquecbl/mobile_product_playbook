import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

/// Use the same Material surface for the inline specimen and the live editor.
Widget materialEditingToolbar(
  BuildContext context, {
  required String name,
  required TextSelectionToolbarAnchors anchors,
  required List<ContextMenuButtonItem> items,
}) {
  if (items.isEmpty) return const SizedBox.shrink();
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  final toolbarTheme = theme.copyWith(
    platform: name == 'AdaptiveTextSelectionToolbar'
        ? TargetPlatform.android
        : theme.platform,
    colorScheme: colors.copyWith(
      surface: theme.cardColor,
      shadow: Colors.transparent,
      surfaceTint: Colors.transparent,
    ),
    shadowColor: Colors.transparent,
  );
  return Theme(
    data: toolbarTheme,
    child: Builder(
      builder: (context) {
        final labels = [
          for (final item in items)
            AdaptiveTextSelectionToolbar.getButtonLabel(context, item),
        ];
        final spelling = name == 'SpellCheckSuggestionsToolbar';
        if (spelling || name.startsWith('Desktop')) {
          // Both SDK panels hard-code their outer corners. Keep their anchor
          // delegates and action buttons, and paint the shared popup surface.
          final popup = PopupMenuTheme.of(context);
          final media = MediaQuery.of(context);
          final insets = EdgeInsets.fromLTRB(
            8,
            media.padding.top + 8,
            8,
            8 + (spelling ? media.viewInsets.bottom : 0),
          );
          final anchor =
              (spelling
                  ? SpellCheckSuggestionsToolbar.getToolbarAnchor(anchors)
                  : anchors.primaryAnchor) -
              insets.topLeft;
          return Padding(
            padding: insets,
            child: CustomSingleChildLayout(
              delegate: spelling
                  ? SpellCheckSuggestionsToolbarLayoutDelegate(anchor: anchor)
                  : DesktopTextSelectionToolbarLayoutDelegate(anchor: anchor),
              child: Material(
                color: popup.color ?? theme.cardColor,
                shape: popup.shape ?? theme.cardTheme.shape,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: spelling ? 165 : 222,
                  child: SingleChildScrollView(
                    primary: false,
                    padding: spelling ? EdgeInsets.zero : popup.menuPadding,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (i, item) in items.indexed)
                          if (spelling)
                            TextSelectionToolbarTextButton(
                              onPressed: item.onPressed,
                              alignment: AlignmentDirectional.centerStart,
                              padding: const EdgeInsetsDirectional.only(
                                start: 20,
                                end: 8,
                              ),
                              child: Text(labels[i]),
                            )
                          else
                            ClipPath(
                              clipper: ShapeBorderClipper(
                                shape: ThemeGeometry.of(context)
                                    .shapeOr(const StadiumBorder()),
                              ),
                              child: DesktopTextSelectionToolbarButton(
                                onPressed: item.onPressed,
                                child: Text(
                                  labels[i],
                                  style: theme.textTheme.labelLarge,
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }
        final buttons = [
          for (final (i, item) in items.indexed)
            TextSelectionToolbarTextButton(
              padding: TextSelectionToolbarTextButton.getPadding(
                i,
                items.length,
              ),
              onPressed: item.onPressed,
              child: Text(labels[i], style: theme.textTheme.labelLarge),
            ),
        ];
        if (name == 'TextSelectionToolbar' ||
            name == 'TextSelectionToolbarTextButton' ||
            (name == 'AdaptiveTextSelectionToolbar' &&
                ThemeGeometry.of(context).radius != null)) {
          return TextSelectionToolbar(
            anchorAbove: anchors.primaryAnchor,
            anchorBelow: anchors.secondaryAnchor ?? anchors.primaryAnchor,
            toolbarBuilder: (context, child) => Material(
              color: theme.cardColor,
              shape: ThemeGeometry.of(context).shapeOr(const StadiumBorder()),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
            children: buttons,
          );
        }
        return AdaptiveTextSelectionToolbar(
          anchors: anchors,
          children: buttons,
        );
      },
    ),
  );
}
