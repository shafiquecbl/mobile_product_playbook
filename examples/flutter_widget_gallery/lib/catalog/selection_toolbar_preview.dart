import 'package:material_ui/material_ui.dart';

import '../sample_value.dart';
import 'material_editing_toolbar.dart';

/// Keep the real toolbar open so its different layouts can be compared on one page.
Widget selectionToolbarPreview(String name) {
  final spelling = name == 'SpellCheckSuggestionsToolbar';
  return SampleValue(spelling ? 'bok' : 'Field notes', (
    context,
    value,
    change,
  ) {
    final theme = Theme.of(context);
    final actions = spelling ? ['book', 'books'] : ['Uppercase', 'Lowercase'];
    final items = [
      for (final action in actions)
        ContextMenuButtonItem(
          label: action,
          onPressed: () => change(
            spelling
                ? action
                : action == 'Uppercase'
                ? value.toUpperCase()
                : value.toLowerCase(),
          ),
        ),
    ];
    const anchor = Offset(8, 8);
    final toolbar = materialEditingToolbar(
      context,
      name: name,
      items: items,
      anchors: const TextSelectionToolbarAnchors(
        primaryAnchor: anchor,
        secondaryAnchor: anchor,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          liveRegion: true,
          child: Text.rich(
            TextSpan(
              children: [
                if (spelling) const TextSpan(text: 'Read the '),
                TextSpan(
                  text: value,
                  style: TextStyle(
                    backgroundColor: theme.textSelectionTheme.selectionColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height:
              (name == 'DesktopTextSelectionToolbar' || spelling
                  ? 136.0
                  : 80.0) *
              (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(
                1.0,
                double.infinity,
              ),
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(padding: EdgeInsets.zero, viewInsets: EdgeInsets.zero),
            child: toolbar,
          ),
        ),
      ],
    );
  });
}
