import 'package:material_ui/material_ui.dart';

import 'way_basket.dart';
import 'way_carousel.dart';
import 'way_challenge.dart';
import 'way_choreography.dart';
import 'way_drag.dart';
import 'way_editor.dart';
import 'way_edition.dart';
import 'way_smart_home.dart';
import 'way_trail_pack.dart';

enum WayStudy {
  trailPack(
    'trail-pack',
    'Offline trail pack',
    'Drag the panel, inspect file sizes and save or retry.',
    Icons.download_for_offline_outlined,
    WayTrailPack(),
  ),
  carousel(
    'carousel',
    'Carousel workshop',
    'Infinite slider, swipe-driven dots and photo parallax',
    Icons.view_carousel_outlined,
    WayCarousel(),
  ),
  drag(
    'drag',
    'Task sheet',
    'Drag the task panel between its two layouts',
    Icons.drag_handle,
    WayDrag(),
  ),
  home(
    'smart-home',
    'Smart home',
    'Directional shimmer and linked room controls',
    Icons.lightbulb_outline,
    WaySmartHome(),
  ),
  choreography(
    'choreography',
    'Archive choreography',
    'Archive a print through an opening and restore it',
    Icons.animation,
    WayChoreography(),
  ),
  challenge(
    'challenge',
    'Onboarding challenge',
    'Move between the introduction and the form',
    Icons.flip_to_front,
    WayChallenge(),
  ),
  editor(
    'editor',
    'Field journal',
    'Animated navigation, side menu and save feedback',
    Icons.edit_note,
    WayEditor(),
  ),
  edition(
    'edition',
    'Edition preview',
    'Branded launch, loading shimmer and error recovery',
    Icons.auto_stories_outlined,
    WayEdition(),
  ),
  basket(
    'basket',
    'Market basket',
    'Add items, expand the basket and adjust quantities',
    Icons.shopping_basket_outlined,
    WayBasket(),
  );

  const WayStudy(this.slug, this.title, this.hint, this.icon, this.demo);
  final String slug, title, hint;
  final IconData icon;
  final Widget demo;
  String get route => '/motion/flutter-way/$slug';
}

class WayStudies extends StatelessWidget {
  const WayStudies({super.key, this.study, required this.onThemeChanged});
  final WayStudy? study;
  final ValueChanged<Brightness> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = study;
    return Scaffold(
      appBar: AppBar(
        title: Text(current?.title ?? 'Flutter Way studies'),
        actions: [
          IconButton(
            tooltip: theme.brightness == Brightness.light
                ? 'Switch to dark mode'
                : 'Switch to light mode',
            icon: Icon(
              theme.brightness == Brightness.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () => onThemeChanged(theme.brightness),
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child:
                current?.demo ??
                ListView(
                  key: const PageStorageKey('way-studies-index'),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    for (final item in WayStudy.values)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(item.icon),
                          title: Text(item.title),
                          subtitle: Text(item.hint),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.pushNamed(context, item.route),
                        ),
                      ),
                    const Divider(),
                    for (final item in const [
                      (
                        'Saved item transfer',
                        '/motion/trail-planner',
                        Icons.favorite_border,
                      ),
                      (
                        'Responsive reading and scroll',
                        '/motion/scroll',
                        Icons.view_agenda_outlined,
                      ),
                      (
                        'Live readings and progress',
                        '/motion/live-data',
                        Icons.show_chart,
                      ),
                      ('Notices and undo', '/motion/notices', Icons.undo),
                    ])
                      ListTile(
                        leading: Icon(item.$3),
                        title: Text(item.$1),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pushNamed(context, item.$2),
                      ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
