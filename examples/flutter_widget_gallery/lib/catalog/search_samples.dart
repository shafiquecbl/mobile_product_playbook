import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

const _lessons = [
  'Linear equations',
  'Quadratic equations',
  'Angles and triangles',
];

List<String> _matches(String query) {
  final term = query.trim().toLowerCase();
  return _lessons
      .where((lesson) => lesson.toLowerCase().contains(term))
      .toList();
}

Iterable<Widget> _results(String query) {
  final matches = _matches(query);
  if (matches.isEmpty) {
    return [
      const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Text('No matching lessons'),
      ),
    ];
  }
  return matches.map(
    (lesson) => ListTile(
      leading: const Icon(Icons.menu_book_outlined, size: 20),
      title: Text(lesson),
    ),
  );
}

Widget lessonSearchAnchor(BuildContext context) => const _LessonAnchor();

class _LessonAnchor extends StatefulWidget {
  const _LessonAnchor();
  @override
  State<_LessonAnchor> createState() => _LessonAnchorState();
}

class _LessonAnchorState extends State<_LessonAnchor> {
  final controller = SearchController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        searchBarTheme: theme.searchBarTheme.copyWith(
          side: const WidgetStatePropertyAll(BorderSide.none),
        ),
      ),
      child: SearchAnchor.bar(
        searchController: controller,
        isFullScreen: true,
        barHintText: 'Search all lessons',
        viewHintText: 'Search all lessons',
        barLeading: const Icon(Icons.search_rounded, size: 20),
        barTrailing: const [Icon(Icons.open_in_full_rounded, size: 18)],
        viewLeading: Builder(
          builder: (context) {
            // Flutter paints the expanded editor transparently. Lay the themed
            // capsule behind it while retaining the route's real text field.
            final window = MediaQueryData.fromView(View.of(context));
            const backWidth = 48.0;
            const gap = 8.0;
            final padding =
                (SearchViewTheme.of(context).barPadding ?? EdgeInsets.zero)
                    .resolve(Directionality.of(context));
            final fieldWidth =
                (MediaQuery.sizeOf(context).width -
                        window.padding.horizontal -
                        padding.horizontal -
                        backWidth -
                        gap)
                    .clamp(0.0, double.infinity);
            return Stack(
              clipBehavior: Clip.none,
              alignment: AlignmentDirectional.centerStart,
              children: [
                PositionedDirectional(
                  start: backWidth + gap,
                  top: 0,
                  bottom: 0,
                  width: fieldWidth,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        color: Theme.of(context).cardColor,
                        shape: ThemeGeometry.of(context)
                            .shapeOr(const StadiumBorder()),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox.square(
                      dimension: backWidth,
                      child: IconButton.filled(
                        style: AppMaterialTheme.cardIconButtonStyle(context),
                        tooltip: MaterialLocalizations.of(context)
                            .backButtonTooltip,
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 19,
                        ),
                      ),
                    ),
                    const SizedBox(width: gap + 12),
                    const Icon(Icons.search_rounded, size: 20),
                  ],
                ),
              ],
            );
          },
        ),
        viewTrailing: [
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) => SizedBox.square(
              dimension: 48,
              child: AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 160),
                child: value.text.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        tooltip: MaterialLocalizations.of(context)
                            .clearButtonTooltip,
                        icon: const Icon(Icons.close_rounded, size: 19),
                        onPressed: controller.clear,
                      ),
              ),
            ),
          ),
        ],
        suggestionsBuilder: (context, controller) {
          final query = controller.text.trim();
          final lessons = _matches(query);
          return [
            SafeArea(
              top: false,
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Semantics(
                      container: true,
                      header: true,
                      liveRegion: true,
                      child: Text(
                        query.isEmpty
                            ? 'Suggested lessons'
                            : 'Results · ${lessons.length}',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (lessons.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          'No matching lessons. Try a different word.',
                        ),
                      )
                    else
                      Card(
                        child: Column(
                          children: [
                            for (final lesson in lessons) ...[
                              if (lesson != lessons.first)
                                const Divider(
                                  height: 1,
                                  indent: 60,
                                  endIndent: 12,
                                ),
                              ListTile(
                                contentPadding:
                                    const EdgeInsetsDirectional.only(
                                      start: 12,
                                      end: 12,
                                    ),
                                minVerticalPadding: 10,
                                leading: Container(
                                  width: 36,
                                  height: 36,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.secondaryContainer,
                                    borderRadius: ThemeGeometry.of(
                                      context,
                                    ).borderRadiusOr(BorderRadius.circular(10)),
                                  ),
                                  child: CustomPaint(
                                    size: const Size.square(23),
                                    painter: _LessonGlyph(
                                      lesson,
                                      theme.colorScheme.onSecondaryContainer,
                                    ),
                                  ),
                                ),
                                horizontalTitleGap: 12,
                                title: _matchLabel(lesson, query),
                                trailing: const Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                ),
                                onTap: () => controller.closeView(lesson),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ];
        },
      ),
    );
  }
}

Widget _matchLabel(String lesson, String query) {
  if (query.isEmpty) return Text(lesson);
  final start = lesson.toLowerCase().indexOf(query.toLowerCase());
  final end = start + query.length;
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(text: lesson.substring(0, start)),
        TextSpan(
          text: lesson.substring(start, end),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        TextSpan(text: lesson.substring(end)),
      ],
    ),
    semanticsLabel: lesson,
  );
}

class _LessonGlyph extends CustomPainter {
  const _LessonGlyph(this.lesson, this.color);
  final String lesson;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path();
    if (lesson == 'Angles and triangles') {
      path.moveTo(2, 19);
      path.lineTo(11.5, 3);
      path.lineTo(21, 19);
      path.close();
    } else if (lesson == 'Linear equations') {
      path.moveTo(3, 2);
      path.lineTo(3, 20);
      path.lineTo(21, 20);
      path.moveTo(3, 19);
      path.lineTo(20, 5);
    } else {
      path.moveTo(2, 19);
      path.lineTo(21, 19);
      path.moveTo(3, 4);
      path.quadraticBezierTo(11.5, 32, 20, 4);
    }
    canvas.drawPath(path, pen);
  }

  @override
  bool shouldRepaint(_LessonGlyph old) =>
      old.lesson != lesson || old.color != color;
}

class InlineLessonSearch extends StatefulWidget {
  const InlineLessonSearch({super.key});

  @override
  State<InlineLessonSearch> createState() => _InlineLessonSearchState();
}

class _InlineLessonSearchState extends State<InlineLessonSearch> {
  final controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 180);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SearchBar(
            controller: controller,
            hintText: 'Filter lessons',
            leading: const Icon(Icons.search_rounded, size: 20),
            trailing: [
              SizedBox(
                width: 48,
                height: 48,
                child: AnimatedSwitcher(
                  duration: duration,
                  child: value.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          tooltip: 'Clear filter',
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: controller.clear,
                        ),
                ),
              ),
            ],
          ),
          AnimatedSize(
            duration: duration,
            alignment: AlignmentDirectional.topStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _results(value.text).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
