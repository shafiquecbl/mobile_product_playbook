import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';
import 'package:flutter/services.dart';

import 'widget_sample.dart';

/// Both toolbars edit the same selection so their effects can be compared.
class EditingToolbarSamples extends StatefulWidget {
  const EditingToolbarSamples({super.key});

  @override
  State<EditingToolbarSamples> createState() => _EditingToolbarSamplesState();
}

class _EditingToolbarSamplesState extends State<EditingToolbarSamples> {
  var value = const TextEditingValue(
    text: 'Edit this example',
    selection: TextSelection(baseOffset: 10, extentOffset: 17),
  );

  void replace(String replacement, {bool select = false}) {
    final range = value.selection;
    final start = range.start;
    setState(() {
      value = value
          .replaced(range, replacement)
          .copyWith(
            selection: TextSelection(
              baseOffset: select ? start : start + replacement.length,
              extentOffset: start + replacement.length,
            ),
          );
    });
  }

  Future<void> clipboard(String action) async {
    final original = value;
    try {
      if (action == 'Paste') {
        final data = await Clipboard.getData(Clipboard.kTextPlain);
        if (!mounted || original != value) return;
        if (data?.text != null) {
          replace(data!.text!, select: true);
        } else {
          notice('Clipboard has no text');
        }
        return;
      }
      await Clipboard.setData(
        ClipboardData(text: value.selection.textInside(value.text)),
      );
      if (!mounted || original != value) return;
      if (action == 'Cut') {
        replace('');
      } else {
        notice('Copied');
      }
    } on PlatformException {
      if (mounted) notice('Clipboard unavailable');
    }
  }

  void notice(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final range = value.selection;
    final selected = range.textInside(value.text);
    final actions = ['Cut', 'Copy', 'Paste'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetSample(
          'TextSelectionToolbarTextButton',
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Material(
              color: theme.cardColor,
              shape: ThemeGeometry.of(context).shapeOr(const StadiumBorder()),
              clipBehavior: Clip.antiAlias,
              child: Wrap(
                children: [
                  for (final (index, action) in actions.indexed)
                    TextSelectionToolbarTextButton(
                      padding: TextSelectionToolbarTextButton.getPadding(
                        index,
                        actions.length,
                      ),
                      onPressed: action == 'Paste' || selected.isNotEmpty
                          ? () => clipboard(action)
                          : null,
                      child: Text(action),
                    ),
                ],
              ),
            ),
          ),
        ),
        SelectableText.rich(
          TextSpan(
            style: theme.textTheme.bodyLarge,
            children: [
              TextSpan(text: range.textBefore(value.text)),
              TextSpan(
                text: selected,
                style: TextStyle(
                  backgroundColor: theme.textSelectionTheme.selectionColor,
                ),
              ),
              TextSpan(text: range.textAfter(value.text)),
            ],
          ),
          onSelectionChanged: (next, cause) {
            if (next.isValid &&
                next.end <= value.text.length &&
                next != range) {
              setState(() => value = value.copyWith(selection: next));
            }
          },
        ),
        const SizedBox(height: 18),
        WidgetSample(
          'DesktopTextSelectionToolbarButton',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DesktopTextSelectionToolbarButton.text',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: 208,
                child: Material(
                  color: theme.cardColor,
                  shape: theme.cardTheme.shape,
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: TextButtonTheme(
                      data: TextButtonThemeData(
                        style: theme.textButtonTheme.style?.copyWith(
                          backgroundColor: WidgetStateProperty.fromMap({
                            WidgetState.hovered:
                                theme.colorScheme.secondaryContainer,
                            WidgetState.focused:
                                theme.colorScheme.secondaryContainer,
                          }),
                        ),
                      ),
                      child: Column(
                        children:
                            [
                                  DesktopTextSelectionToolbarButton(
                                    onPressed: selected.isEmpty
                                        ? null
                                        : () => clipboard('Copy'),
                                    child: const Text('Copy'),
                                  ),
                                  DesktopTextSelectionToolbarButton.text(
                                    context: context,
                                    onPressed: selected.isEmpty
                                        ? null
                                        : () => replace(
                                            selected == selected.toUpperCase()
                                                ? selected.toLowerCase()
                                                : selected.toUpperCase(),
                                            select: true,
                                          ),
                                    text: 'Change case',
                                  ),
                                ]
                                .map(
                                  (button) => ClipRRect(
                                    borderRadius: ThemeGeometry.of(
                                      context,
                                    ).borderRadiusOr(BorderRadius.circular(24)),
                                    child: button,
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
