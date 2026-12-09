import 'package:cupertino_ui/cupertino_ui.dart';

import '../specimen.dart';

final List<Specimen> cupertinoEditing = [
  for (final name in [
    'CupertinoAdaptiveTextSelectionToolbar',
    'CupertinoTextSelectionToolbar',
    'CupertinoTextSelectionToolbarButton',
    'CupertinoDesktopTextSelectionToolbar',
    'CupertinoDesktopTextSelectionToolbarButton',
    'CupertinoSpellCheckSuggestionsToolbar',
  ])
    Specimen(
      name,
      SdkLibrary.cupertino,
      'Editing menus',
      (_) => _editingMenu(name),
    ),
  Specimen(
    'CupertinoMagnifier',
    SdkLibrary.cupertino,
    'Text entry',
    (_) => const SizedBox(
      height: 135,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text('Evening ridge', style: TextStyle(fontSize: 28)),
          CupertinoMagnifier(size: Size(115, 54)),
        ],
      ),
    ),
  ),
  Specimen(
    'CupertinoTextMagnifier',
    SdkLibrary.cupertino,
    'Text entry',
    (_) => const _TextLoupe(),
  ),
];

Widget _editingMenu(String name) {
  final spelling = name == 'CupertinoSpellCheckSuggestionsToolbar';
  final desktop = name.contains('Desktop');
  String word = spelling ? 'Rigde' : 'Ridge';
  return StatefulBuilder(
    builder: (context, update) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          word,
          style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
        ),
        CupertinoButton(
          child: Text(
            spelling ? 'Show spelling suggestions' : 'Show editing actions',
          ),
          onPressed: () async {
            final result = await showCupertinoModalPopup<String>(
              context: context,
              builder: (overlayContext) => SizedBox.expand(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final center = Offset(
                      constraints.maxWidth / 2,
                      constraints.maxHeight / 2,
                    );
                    final anchors = TextSelectionToolbarAnchors(
                      primaryAnchor: center - const Offset(0, 24),
                      secondaryAnchor: center + const Offset(0, 24),
                    );
                    final labels = spelling
                        ? ['Ridge', 'Bridge']
                        : ['Uppercase', 'Lowercase'];
                    final items = [
                      for (final label in labels)
                        ContextMenuButtonItem(
                          label: label,
                          onPressed: () => Navigator.pop(
                            context,
                            spelling
                                ? label
                                : label == 'Uppercase'
                                ? word.toUpperCase()
                                : word.toLowerCase(),
                          ),
                        ),
                    ];
                    final toolbar = switch (name) {
                      'CupertinoSpellCheckSuggestionsToolbar' =>
                        CupertinoSpellCheckSuggestionsToolbar(
                          anchors: anchors,
                          buttonItems: items,
                        ),
                      'CupertinoAdaptiveTextSelectionToolbar' =>
                        CupertinoAdaptiveTextSelectionToolbar.buttonItems(
                          anchors: anchors,
                          buttonItems: items,
                        ),
                      _ when desktop => CupertinoDesktopTextSelectionToolbar(
                        anchor: anchors.primaryAnchor,
                        children: [
                          for (final item in items)
                            CupertinoDesktopTextSelectionToolbarButton.text(
                              text: item.label!,
                              onPressed: item.onPressed,
                            ),
                        ],
                      ),
                      _ => CupertinoTextSelectionToolbar(
                        anchorAbove: anchors.primaryAnchor,
                        anchorBelow: anchors.secondaryAnchor!,
                        children: [
                          for (final item in items)
                            CupertinoTextSelectionToolbarButton.text(
                              text: item.label!,
                              onPressed: item.onPressed,
                            ),
                        ],
                      ),
                    };
                    return Stack(
                      children: [
                        ModalBarrier(
                          color: CupertinoTheme.of(context)
                              .scaffoldBackgroundColor,
                          semanticsLabel: 'Dismiss menu',
                          onDismiss: () => Navigator.pop(context),
                        ),
                        Center(
                          child: IgnorePointer(
                            child: Text(
                              word,
                              style: CupertinoTheme.of(context)
                                  .textTheme
                                  .navTitleTextStyle,
                            ),
                          ),
                        ),
                        Positioned.fill(child: toolbar),
                      ],
                    );
                  },
                ),
              ),
            );
            if (context.mounted && result != null) update(() => word = result);
          },
        ),
      ],
    ),
  );
}

class _TextLoupe extends StatefulWidget {
  const _TextLoupe();

  @override
  State<_TextLoupe> createState() => _TextLoupeState();
}

class _TextLoupeState extends State<_TextLoupe> {
  final controller = TextEditingController(text: 'Evening ridge');

  @override
  Widget build(BuildContext context) => Column(
    children: [
      CupertinoTextField(
        controller: controller,
        magnifierConfiguration: TextMagnifierConfiguration(
          magnifierBuilder: (context, controller, info) =>
              CupertinoTextMagnifier(
                controller: controller,
                magnifierInfo: info,
              ),
        ),
      ),
      const Padding(
        padding: EdgeInsets.only(top: 8),
        child: Text('Touch and hold a word, then drag a selection handle.'),
      ),
    ],
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
