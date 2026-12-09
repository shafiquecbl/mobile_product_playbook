import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import '../sample_value.dart';
import 'inset_material_banner.dart';

Widget collectionRow(BuildContext context) {
  final colors = Theme.of(context).colorScheme;
  return SampleValue(
    true,
    (_, selected, change) => Card(
      child: MergeSemantics(
        child: ListTile(
          selected: selected,
          selectedColor: colors.onSurface,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          leading: CircleAvatar(
            backgroundColor: colors.secondaryContainer,
            foregroundColor: colors.onSecondaryContainer,
            child: const Icon(Icons.menu_book_outlined),
          ),
          title: const Text('Field studies'),
          trailing: ExcludeFocus(
            child: SizedBox.square(
              dimension: 24,
              child: Checkbox(
                value: selected,
                onChanged: (value) => change(value!),
              ),
            ),
          ),
          onTap: () => change(!selected),
        ),
      ),
    ),
  );
}

Widget openingTimes(BuildContext context) => const ExpansionTile(
  initiallyExpanded: true,
  title: Text('Opening times'),
  children: [
    Divider(height: 1, indent: 16, endIndent: 16),
    ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      title: Text('Monday to Friday · 9–5'),
    ),
  ],
);

Widget studySessions(BuildContext context) {
  final theme = Theme.of(context);
  return SampleValue(
    true,
    (_, expanded, change) => Card(
      child: IconButtonTheme(
        data: IconButtonThemeData(
          style: IconButton.styleFrom(backgroundColor: Colors.transparent),
        ),
        child: ExpansionPanelList(
          elevation: 0,
          expandedHeaderPadding: EdgeInsets.zero,
          expandIconColor: theme.colorScheme.onSurface,
          expansionCallback: (_, next) => change(next),
          children: [
            ExpansionPanel(
              backgroundColor: theme.cardColor,
              canTapOnHeader: true,
              isExpanded: expanded,
              headerBuilder: (_, _) =>
                  const ListTile(title: Text('Study sessions')),
              body: const Column(
                children: [
                  Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: Icon(Icons.calendar_today_outlined, size: 21),
                    title: Text('Friday · 10:00 AM'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget notificationBadge() => Semantics(
  label: 'New notification',
  child: const Badge(child: Icon(Icons.notifications_outlined, size: 30)),
);
Widget messageBadge() => Semantics(
  label: 'Unread messages',
  child: Badge.count(
    count: 3,
    child: const Icon(Icons.inbox_outlined, size: 30),
  ),
);
Widget initialsAvatar(BuildContext context) => CircleAvatar(
  backgroundColor:
      Theme.of(context).extension<BadgePalette>()?.sage ??
      Theme.of(context).colorScheme.secondaryContainer,
  foregroundColor: Theme.of(context).colorScheme.onSurface,
  child: const Text('AD'),
);

Widget badgeExamples(BuildContext context) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    for (final (label, face) in [
      ('Badge', notificationBadge()),
      ('Badge.count', messageBadge()),
      ('CircleAvatar', initialsAvatar(context)),
    ])
      Expanded(
        child: Column(
          children: [
            SizedBox(height: 48, child: Center(child: face)),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
  ],
);

Widget bookmarkTip(BuildContext context) {
  final theme = Theme.of(context);
  final decoration = theme.tooltipTheme.decoration;
  return Align(
    alignment: Alignment.centerLeft,
    child: Tooltip(
      message: 'Keep this item',
      triggerMode: TooltipTriggerMode.tap,
      decoration: ShapeDecoration(
        color:
            (decoration is BoxDecoration ? decoration.color : null) ??
            theme.colorScheme.inverseSurface,
        shape: _TooltipBubble(
          ThemeGeometry.of(context)
              .borderRadiusOr(const BorderRadius.all(Radius.circular(12))),
        ),
      ),
      positionDelegate: (layout) {
        final x = layout.target.dx + layout.targetSize.width / 2 + 10;
        if (x + layout.tooltipSize.width + 8 > layout.overlaySize.width) {
          return positionDependentBox(
            size: layout.overlaySize,
            childSize: layout.tooltipSize,
            target: layout.target,
            preferBelow: true,
            verticalOffset: layout.targetSize.height / 2 + 6,
          );
        }
        return Offset(
          x,
          (layout.target.dy - layout.tooltipSize.height / 2).clamp(
            0.0,
            (layout.overlaySize.height - layout.tooltipSize.height).clamp(
              0.0,
              double.infinity,
            ),
          ),
        );
      },
      child: Builder(
        builder: (buttonContext) => IconButton.filled(
          style: AppMaterialTheme.cardIconButtonStyle(buttonContext),
          icon: const Icon(Icons.bookmark_border_rounded),
          onPressed: () => buttonContext
              .findAncestorStateOfType<TooltipState>()
              ?.ensureTooltipVisible(),
        ),
      ),
    ),
  );
}

class _TooltipBubble extends RoundedRectangleBorder {
  const _TooltipBubble(BorderRadius radius) : super(borderRadius: radius);
  @override
  bool get preferPaintInterior => false;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => Path.combine(
    PathOperation.union,
    super.getOuterPath(rect, textDirection: textDirection),
    Path()
      ..moveTo(rect.left + 1, rect.center.dy - 6)
      ..lineTo(rect.left - 7, rect.center.dy)
      ..lineTo(rect.left + 1, rect.center.dy + 6)
      ..close(),
  );
}

SnackBar collectionNotice() => SnackBar(
  content: const Text('Saved to collection'),
  // SnackBarAction dismisses its own message when activated.
  action: SnackBarAction(label: 'Dismiss', onPressed: () {}),
);

MaterialBanner editionNotice(BuildContext context, VoidCallback dismiss) =>
    InsetMaterialBanner(
      MaterialBanner(
        leading: Icon(
          Icons.info_outline_rounded,
          color: Theme.of(context).colorScheme.onSecondaryContainer,
        ),
        content: const Text('A new edition is ready.'),
        actions: [TextButton(onPressed: dismiss, child: const Text('Dismiss'))],
      ),
    );

Widget navigationGlyphs(BuildContext context) {
  final labels = Theme.of(context).textTheme.labelMedium;
  return LayoutBuilder(
    builder: (context, constraints) {
      final twoColumns =
          constraints.maxWidth >= 300 &&
          MediaQuery.textScalerOf(context).scale(14) <= 18;
      final width = twoColumns
          ? (constraints.maxWidth - 12) / 2
          : constraints.maxWidth;
      return Wrap(
        spacing: 12,
        runSpacing: 16,
        children: [
          for (final (label, glyph) in const <(String, Widget)>[
            ('BackButtonIcon', BackButtonIcon()),
            ('CloseButtonIcon', CloseButtonIcon()),
            ('DrawerButtonIcon', DrawerButtonIcon()),
            ('EndDrawerButtonIcon', EndDrawerButtonIcon()),
          ])
            SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: labels),
                  const SizedBox(height: 8),
                  ExcludeSemantics(child: glyph),
                ],
              ),
            ),
        ],
      );
    },
  );
}
