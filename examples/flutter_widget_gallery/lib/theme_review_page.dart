import 'package:material_ui/material_ui.dart';

import 'catalogue_page.dart';
import 'review_section.dart';
import 'theme_preview/chip_type_review.dart';
import 'theme_preview/control_type_review.dart';
import 'theme_preview/controls.dart';
import 'theme_preview/feedback.dart';
import 'theme_preview/navigation.dart';
import 'widget_sample.dart';

class ThemeReviewPage extends StatefulWidget {
  const ThemeReviewPage({
    super.key,
    required this.onThemeChanged,
    required this.presetMenu,
  });

  final ValueChanged<Brightness> onThemeChanged;
  final Widget presetMenu;

  @override
  State<ThemeReviewPage> createState() => _ThemeReviewPageState();
}

class _ThemeReviewPageState extends State<ThemeReviewPage>
    with SingleTickerProviderStateMixin {
  static final groups = <String, List<WidgetSample>>{
    ...controlGroups,
    ...navigationGroups,
    ...feedbackGroups,
  };
  late final headings = [
    for (final title in groups.keys) GlobalKey(debugLabel: title),
  ];
  late final tabs = TabController(length: headings.length, vsync: this);
  final viewport = GlobalKey();
  final scroll = ScrollController();
  int? jumpTarget;
  int request = 0;
  bool syncScheduled = false;

  @override
  void initState() {
    super.initState();
    scroll.addListener(scheduleSync);
  }

  // Measure in this scroll view. Several specimens have their own scrollables.
  double sectionTop(int index) {
    final section =
        headings[index].currentContext!.findRenderObject()! as RenderBox;
    final frame = viewport.currentContext!.findRenderObject()!;
    return section.localToGlobal(Offset.zero, ancestor: frame).dy;
  }

  void syncFromScroll() {
    if (jumpTarget != null ||
        !scroll.hasClients ||
        !scroll.position.hasContentDimensions) {
      return;
    }
    final position = scroll.position;
    final atBottom =
        position.maxScrollExtent > 0 &&
        position.pixels >= position.maxScrollExtent - 1;
    var visible = headings.length - 1;
    if (!atBottom) {
      while (visible > 0 && sectionTop(visible) > 1) {
        visible--;
      }
    }
    if (tabs.index != visible) tabs.index = visible;
  }

  void scheduleSync() {
    if (syncScheduled) return;
    syncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      syncScheduled = false;
      if (mounted) syncFromScroll();
    });
  }

  Future<void> jumpTo(int index) async {
    final token = ++request;
    jumpTarget = index;
    FocusManager.instance.primaryFocus?.unfocus();
    final offset = (scroll.offset + sectionTop(index))
        .clamp(scroll.position.minScrollExtent, scroll.position.maxScrollExtent)
        .toDouble();
    if (MediaQuery.disableAnimationsOf(context)) {
      scroll.jumpTo(offset);
    } else {
      await scroll.animateTo(
        offset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    if (!mounted || request != token) return;
    jumpTarget = null;
    syncFromScroll();
  }

  @override
  void dispose() {
    request++;
    scroll.dispose();
    tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const Text('Theme review'),
        actions: [
          widget.presetMenu,
          PopupMenuButton<String>(
            tooltip: 'Gallery options',
            onSelected: (route) => Navigator.pushNamed(context, route),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: ControlTypeReview.route,
                child: Text('Control typography'),
              ),
              PopupMenuItem(
                value: ChipTypeReview.route,
                child: Text('Chip typography'),
              ),
              PopupMenuItem(
                value: '/compositions',
                child: Text('Approved compositions'),
              ),
              PopupMenuItem(
                value: '/autocomplete-material',
                child: Text('Autocomplete · Material'),
              ),
              PopupMenuItem(
                value: '/autocomplete-soft',
                child: Text('Autocomplete · Soft UI'),
              ),
              PopupMenuItem(value: '/radius', child: Text('Radius preview')),
              PopupMenuItem(value: '/press', child: Text('Press feedback')),
              PopupMenuItem(value: '/motion', child: Text('Motion gallery')),
              PopupMenuItem(value: '/folio', child: Text('Folio CRM')),
            ],
          ),
          IconButton(
            tooltip: brightness == Brightness.light
                ? 'Switch to dark mode'
                : 'Switch to light mode',
            icon: Icon(
              brightness == Brightness.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () => widget.onThemeChanged(brightness),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                TabBar(
                  key: const ValueKey('theme-group-tabs'),
                  controller: tabs,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  onTap: jumpTo,
                  tabs: [for (final title in groups.keys) Tab(text: title)],
                ),
                Expanded(
                  child: NotificationListener<SizeChangedLayoutNotification>(
                    onNotification: (_) {
                      scheduleSync();
                      return false;
                    },
                    child: NotificationListener<ScrollMetricsNotification>(
                      onNotification: (event) {
                        if (event.depth == 0) scheduleSync();
                        return false;
                      },
                      child: SizedBox.expand(
                        key: viewport,
                        child: SingleChildScrollView(
                          key: const PageStorageKey('theme-preview-scroll'),
                          controller: scroll,
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (final (index, group)
                                  in groups.entries.indexed)
                                SizeChangedLayoutNotifier(
                                  child: Padding(
                                    key: headings[index],
                                    padding: const EdgeInsets.only(top: 12),
                                    child: ReviewSection(
                                      group.key,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: group.value,
                                      ),
                                    ),
                                  ),
                                ),
                              FilledButton(
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder: (_) => CataloguePage(
                                      onThemeChanged: widget.onThemeChanged,
                                    ),
                                  ),
                                ),
                                child: const Text('Browse Material widgets'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
