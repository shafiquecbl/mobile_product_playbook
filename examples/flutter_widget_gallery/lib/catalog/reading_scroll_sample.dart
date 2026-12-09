import 'package:material_ui/material_ui.dart';

class ReadingScrollSample extends StatefulWidget {
  const ReadingScrollSample({super.key});

  @override
  State<ReadingScrollSample> createState() => _ReadingScrollSampleState();
}

class _ReadingScrollSampleState extends State<ReadingScrollSample> {
  final _controller = ScrollController();
  final _titles = [
    'Field notes',
    'Printed matter',
    'Colour studies',
    'Paper and ink',
    'Ways of seeing',
    'The working studio',
    'Collected prints',
    'Drawing lines',
  ];
  int _edition = 1;
  bool _refreshing = false;

  Future<void> _refresh() async {
    setState(() => _refreshing = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _titles.insert(0, 'Field notes · Edition ${++_edition}');
      _refreshing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final list = ListView.separated(
      controller: _controller,
      primary: false,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 12, 4),
      itemCount: _titles.length,
      separatorBuilder: (_, _) => const Divider(indent: 12, endIndent: 6),
      itemBuilder: (_, index) => Semantics(
        container: true,
        child: ListTile(
          leading: const Icon(Icons.menu_book_outlined),
          title: Text(_titles[index]),
        ),
      ),
    );
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 185,
        child: RefreshIndicator(
          onRefresh: _refresh,
          displacement: 8,
          elevation: 0,
          color: theme.progressIndicatorTheme.color,
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context)
                .copyWith(scrollbars: false),
            // Scrollbar otherwise substitutes CupertinoScrollbar on iOS.
            child: Theme(
              data: theme.platform == TargetPlatform.iOS
                  ? theme.copyWith(platform: TargetPlatform.android)
                  : theme,
              child: Scrollbar(
                controller: _controller,
                thumbVisibility: true,
                trackVisibility: true,
                child: Theme(
                  data: theme,
                  child: AnimatedPadding(
                    padding: EdgeInsets.only(top: _refreshing ? 48 : 0),
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 160),
                    curve: Curves.easeOut,
                    child: list,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
