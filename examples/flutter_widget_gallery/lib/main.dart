import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:soft_ui_flutter/material.dart';

import 'autocomplete_comparison/comparison_page.dart';
import 'composition_review_page.dart';
import 'folio/folio_home.dart';
import 'folio/component_styles.dart';
import 'motion/motion_gallery.dart';
import 'motion/flutter_way/way_studies.dart';
import 'motion/reading_library_page.dart';
import 'motion/reusable_motion_page.dart';
import 'motion/trail_planner_page.dart';
import 'press_comparison_page.dart';
import 'radius_preview_page.dart';
import 'theme_review_page.dart';
import 'surface_style_menu.dart';
import 'theme_preview/chip_type_review.dart';
import 'theme_preview/control_type_review.dart';

void main() => runApp(const WidgetGallery());

class WidgetGallery extends StatefulWidget {
  const WidgetGallery({super.key, this.startInFolio = false});
  final bool startInFolio;

  @override
  State<WidgetGallery> createState() => _WidgetGalleryState();
}

class _WidgetGalleryState extends State<WidgetGallery> {
  final folioStyles = FolioStyles();
  final mode = ValueNotifier(ThemeMode.system);
  late final settings = ValueNotifier(
    ThemeSettings(
      surfaceStyle: widget.startInFolio
          ? SurfaceStyle.outlined
          : SurfaceStyle.soft,
    ),
  );

  void toggleMode(Brightness current) {
    mode.value = current == Brightness.light ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  void dispose() {
    folioStyles.dispose();
    mode.dispose();
    settings.dispose();
    super.dispose();
  }

  late final Map<String, WidgetBuilder> _routes = {
    '/': (_) => ThemeReviewPage(
      onThemeChanged: toggleMode,
      presetMenu: SurfaceStyleMenu(settings: settings, styles: folioStyles),
    ),
    '/autocomplete-material': (_) =>
        const AutocompleteComparisonPage(softImport: false),
    '/autocomplete-soft': (_) =>
        const AutocompleteComparisonPage(softImport: true),
    '/compositions': (_) => CompositionReviewPage(onThemeChanged: toggleMode),
    '/folio': (_) => ListenableBuilder(
      listenable: folioStyles,
      builder: (context, _) => FolioHome(
        onThemeChanged: toggleMode,
        customTabs: folioStyles[FolioGroup.tabs] != FolioFinish.preset,
        titleMenu: (title) => SurfaceStyleMenu(
          settings: settings,
          styles: folioStyles,
          title: title,
        ),
      ),
    ),
    '/motion/flutter-way': (_) => WayStudies(onThemeChanged: toggleMode),
    for (final study in WayStudy.values)
      study.route: (_) => WayStudies(study: study, onThemeChanged: toggleMode),
    '/motion/trail-planner': (_) =>
        TrailPlannerPage(onThemeChanged: toggleMode),
    '/motion/library': (_) => ReadingLibraryPage(onThemeChanged: toggleMode),
    '/motion/reusable': (_) => ReusableMotionPage(onThemeChanged: toggleMode),
    '/motion': (_) => MotionGallery(onThemeChanged: toggleMode),
    for (final group in MotionGroup.values)
      group.route: (_) =>
          MotionGallery(group: group, onThemeChanged: toggleMode),
    '/press': (_) => PressComparisonPage(onThemeChanged: toggleMode),
    ControlTypeReview.route: (_) =>
        ControlTypeReview(onThemeChanged: toggleMode),
    ChipTypeReview.route: (_) => ChipTypeReview(onThemeChanged: toggleMode),
    '/radius': (_) => ValueListenableBuilder<ThemeSettings>(
      valueListenable: settings,
      builder: (_, current, _) => RadiusPreviewPage(
        settings: current,
        onChanged: (next) => settings.value = next,
        onThemeChanged: toggleMode,
      ),
    ),
  };

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([settings, mode, folioStyles]),
    builder: (_, _) => MaterialApp(
      title: widget.startInFolio ? 'Folio' : 'Flutter widget gallery',
      initialRoute: widget.startInFolio ? '/folio' : null,
      debugShowCheckedModeBanner: false,
      theme: folioStyles.apply(
        AppMaterialTheme.light(settings: settings.value),
      ),
      darkTheme: folioStyles.apply(
        AppMaterialTheme.dark(settings: settings.value),
      ),
      themeMode: mode.value,
      onGenerateInitialRoutes: (name) {
        // A motion deep link should not mount the full selection catalogue behind it.
        if (name == '/folio') {
          return [
            MaterialPageRoute<void>(
              settings: const RouteSettings(name: '/folio'),
              builder: _routes['/folio']!,
            ),
          ];
        }
        final root =
            _routes.containsKey(name) &&
                (name == '/motion' || name.startsWith('/motion/'))
            ? '/motion'
            : '/';
        return [
          for (final path in [
            root,
            if (name.startsWith('/motion/flutter-way/') &&
                _routes.containsKey(name))
              '/motion/flutter-way',
            if (name != root && _routes.containsKey(name)) name,
          ])
            MaterialPageRoute<void>(
              settings: RouteSettings(name: path),
              builder: _routes[path]!,
            ),
        ];
      },
      routes: _routes,
    ),
  );
}
