import 'package:material_ui/material_ui.dart';

import 'ambient_demo.dart';
import 'live_data_demo.dart';
import 'loading_demo.dart';
import 'media_demo.dart';
import 'navigation_demo.dart';
import 'notice_demo.dart';
import 'press_samples.dart';
import 'queue_demo.dart';
import 'reveal_demo.dart';
import 'scroll_demo.dart';
import 'selection_demo.dart';
import 'sheet_demo.dart';

enum MotionGroup {
  press(
    'press',
    'Tap, hold & repeat',
    'Compare button presses, release a hold early, then try again.',
    Icons.touch_app_outlined,
    PressSamples(includeHold: true),
  ),
  selection(
    'selection',
    'Selection & toggles',
    'Switch plans twice while the route notes are moving.',
    Icons.toggle_on_outlined,
    SelectionDemo(),
  ),
  reveal(
    'reveal',
    'Menus & reveal',
    'Open a menu, then reverse it before it settles.',
    Icons.unfold_more_rounded,
    RevealDemo(),
  ),
  navigation(
    'navigation',
    'Screen transitions',
    'Open a trail, pull down its photo, then release.',
    Icons.open_in_full_rounded,
    NavigationDemo(),
  ),
  queue(
    'queue',
    'List changes',
    'Drag a deck or use its menu to move it up or down.',
    Icons.format_list_numbered_rounded,
    QueueDemo(),
  ),
  scroll(
    'scroll',
    'Scroll & layout',
    'Scroll down, change direction and resize the view.',
    Icons.view_day_outlined,
    ScrollDemo(),
  ),
  sheet(
    'sheets',
    'Sheets & keyboard',
    'Drag the sheet, scroll its contents and edit a field.',
    Icons.vertical_align_bottom_rounded,
    SheetDemo(),
  ),
  loading(
    'loading',
    'Loading & recovery',
    'Load the coast map, interrupt a slow load or retry a failure.',
    Icons.sync_rounded,
    LoadingDemo(),
  ),
  notices(
    'notices',
    'Notifications & undo',
    'Archive two notes, then undo the first from its notice.',
    Icons.notifications_outlined,
    NoticeDemo(),
  ),
  live(
    'live-data',
    'Text & live values',
    'Interrupt a reply or change the tide while the gauge moves.',
    Icons.show_chart_rounded,
    LiveDataDemo(),
  ),
  media(
    'media',
    'Pan & zoom',
    'Fly between landmarks, then touch the map mid-flight.',
    Icons.zoom_in_map_rounded,
    MediaDemo(),
  ),
  ambient(
    'ambient',
    'Expressive & ambient',
    'Double-tap the coast to save it, then change the wind.',
    Icons.air_rounded,
    AmbientDemo(),
  );

  const MotionGroup(this.slug, this.title, this.hint, this.icon, this.demo);
  final String slug, title, hint;
  final IconData icon;
  final Widget demo;
  String get route => '/motion/$slug';
}

class MotionGallery extends StatelessWidget {
  const MotionGallery({super.key, this.group, required this.onThemeChanged});
  final MotionGroup? group;
  final ValueChanged<Brightness> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = group;
    final isLight = theme.brightness == Brightness.light;
    return Scaffold(
      appBar: AppBar(
        leading: current == null
            ? IconButton(
                tooltip: 'Widget gallery',
                icon: const Icon(Icons.widgets_outlined),
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    Navigator.pushReplacementNamed(context, '/');
                  }
                },
              )
            : null,
        title: Text(current?.title ?? 'Motion gallery'),
        actions: [
          IconButton(
            tooltip: isLight ? 'Switch to dark mode' : 'Switch to light mode',
            icon: Icon(
              isLight ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            onPressed: () => onThemeChanged(theme.brightness),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: current != null
            ? Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: current == MotionGroup.scroll ? 960 : 600,
                  ),
                  child: current.demo,
                ),
              )
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: ListView(
                    key: const PageStorageKey('motion-index'),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.animation),
                          title: const Text('Flutter Way studies'),
                          subtitle: const Text(
                            'Explore the new interaction studies.',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.pushNamed(
                            context,
                            '/motion/flutter-way',
                          ),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.hiking_outlined),
                          title: const Text('Trail planner'),
                          subtitle: const Text(
                            'Hold to confirm, repeat and save a favourite.',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.pushNamed(
                            context,
                            '/motion/trail-planner',
                          ),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.layers_outlined),
                          title: const Text('Reusable motion'),
                          subtitle: const Text(
                            'Try all five interactions in one reading plan.',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () =>
                              Navigator.pushNamed(context, '/motion/reusable'),
                        ),
                      ),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.bookmarks_outlined),
                          title: const Text('Reading library'),
                          subtitle: const Text(
                            'Saved articles, refresh and streaming summaries.',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () =>
                              Navigator.pushNamed(context, '/motion/library'),
                        ),
                      ),
                      for (final item in MotionGroup.values) ...[
                        if (const [0, 3, 6, 9].contains(item.index))
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 16, 4, 6),
                            child: Text(switch (item.index) {
                              0 => 'Controls',
                              3 => 'Navigation & layout',
                              6 => 'Actions & feedback',
                              _ => 'Live content & media',
                            }, style: theme.textTheme.titleMedium),
                          ),
                        Card(
                          child: ListTile(
                            leading: Icon(
                              item.icon,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            title: Text(item.title),
                            subtitle: Text(item.hint),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () =>
                                Navigator.pushNamed(context, item.route),
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                    ],
                  ),
                ),
              ),
      ),
      bottomNavigationBar: current == null
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Previous group',
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: current.index == 0
                          ? null
                          : () => Navigator.pushReplacementNamed(
                              context,
                              MotionGroup.values[current.index - 1].route,
                            ),
                    ),
                    Expanded(
                      child: Center(
                        heightFactor: 1,
                        child: Text(
                          'Group ${current.index + 1} of ${MotionGroup.values.length}',
                          style: theme.textTheme.labelLarge,
                        ),
                      ),
                    ),
                    if (current == MotionGroup.values.last)
                      TextButton(
                        onPressed: () => Navigator.popUntil(
                          context,
                          (route) =>
                              route.settings.name == '/motion' || route.isFirst,
                        ),
                        child: const Text('All groups'),
                      )
                    else
                      IconButton(
                        tooltip: 'Next group',
                        icon: const Icon(Icons.arrow_forward_rounded),
                        onPressed: () => Navigator.pushReplacementNamed(
                          context,
                          MotionGroup.values[current.index + 1].route,
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
