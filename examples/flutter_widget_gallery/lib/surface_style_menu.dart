import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'folio/component_styles.dart';
import 'folio/component_style_sheet.dart';

/// Changes the application theme while the screen, selection and scroll stay mounted.
class SurfaceStyleMenu extends StatelessWidget {
  const SurfaceStyleMenu({
    super.key,
    required this.settings,
    this.styles,
    this.title,
  });

  final ValueNotifier<ThemeSettings> settings;
  final FolioStyles? styles;
  final String? title;
  bool get folio => title != null;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<ThemeSettings>(
    valueListenable: settings,
    builder: (context, current, _) => PopupMenuButton<String>(
      tooltip: 'Choose theme preset',
      initialValue: current.preset.name,
      onSelected: (value) {
        if (value == 'defaults') {
          styles!.reset();
          return;
        }
        if (value == 'components') {
          showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            isScrollControlled: true,
            builder: (_) => ComponentStyleSheet(styles: styles!),
          );
          return;
        }
        if (value == 'gallery') {
          Navigator.pushNamed(context, '/');
          return;
        }
        final style = ThemePreset.values.byName(value);
        if (style == current.preset) return;
        settings.value = ThemeSettings(
          preset: style,
          radius: current.radius,
          seedColor: current.seedColor,
          density: current.density,
          fontFamily: current.fontFamily,
          textTheme: current.textTheme,
          lightScheme: current.lightScheme,
          darkScheme: current.darkScheme,
          pressFeedback: current.pressFeedback,
        );
      },
      itemBuilder: (_) => [
        for (final style in ThemePreset.values)
          PopupMenuItem(
            value: style.name,
            child: Text(switch (style) {
              ThemePreset.softSurface => 'Soft Surface',
              ThemePreset.studio => 'Studio',
              ThemePreset.outlined => 'Outlined',
              ThemePreset.tonal => 'Tonal',
              ThemePreset.flat => 'Flat',
              ThemePreset.layered => 'Layered outline',
            }),
          ),
        if (styles != null) ...[
          const PopupMenuDivider(),
          const PopupMenuItem(
            value: 'components',
            child: Text('Component styles'),
          ),
          if (styles!.hasOverrides)
            const PopupMenuItem(
              value: 'defaults',
              child: Text('Use preset defaults'),
            ),
          if (folio)
            const PopupMenuItem(
              value: 'gallery',
              child: Text('Widget gallery'),
            ),
        ],
      ],
      icon: title == null ? const Icon(Icons.palette_outlined) : null,
      child: title == null
          ? null
          : ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                ],
              ),
            ),
    ),
  );
}
