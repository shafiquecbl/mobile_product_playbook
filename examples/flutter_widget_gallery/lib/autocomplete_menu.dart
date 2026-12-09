import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'menu_option_face.dart';

class AutocompleteMenu extends StatefulWidget {
  const AutocompleteMenu({
    super.key,
    required this.options,
    required this.onSelected,
  });

  final Iterable<String> options;
  final ValueChanged<String> onSelected;

  @override
  State<AutocompleteMenu> createState() => _AutocompleteMenuState();
}

class _AutocompleteMenuState extends State<AutocompleteMenu> {
  final activeRow = GlobalKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    AutocompleteHighlightedOption.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = activeRow.currentContext;
      if (row != null) Scrollable.ensureVisible(row, alignment: .5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final popup = PopupMenuTheme.of(context);
    final highlight = AutocompleteHighlightedOption.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: popup.color,
        shape: popup.shape,
        elevation: popup.elevation ?? 0,
        surfaceTintColor: popup.surfaceTintColor,
        shadowColor: popup.shadowColor,
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 200),
          child: SingleChildScrollView(
            primary: false,
            padding: popup.menuPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (index, option) in widget.options.indexed)
                  Semantics(
                    key: index == highlight ? activeRow : null,
                    button: true,
                    child: InkWell(
                      customBorder:
                          MenuButtonTheme.of(context).style?.shape?.resolve({
                            if (index == highlight) WidgetState.focused,
                          }) ??
                          ThemeGeometry.of(context)
                              .shapeOr(const StadiumBorder()),
                      onTap: () => widget.onSelected(option),
                      child: menuOptionFace(
                        option,
                        selected: false,
                        highlighted: index == highlight,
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
