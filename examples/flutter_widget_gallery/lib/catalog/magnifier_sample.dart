import 'package:material_ui/material_ui.dart';

import '../sample_value.dart';

Widget magnifierSample(BuildContext context) => SampleValue(.5, (
  context,
  position,
  move,
) {
  final theme = Theme.of(context);
  return LayoutBuilder(
    builder: (context, bounds) {
      final lens = Magnifier.kDefaultMagnifierSize;
      final travel = (bounds.maxWidth - lens.width).clamp(0.0, bounds.maxWidth);
      void track(Offset point) {
        if (travel > 0) {
          move(((point.dx - lens.width / 2) / travel).clamp(0.0, 1.0));
        }
      }

      final next = (position + .15).clamp(0.0, 1.0);
      final previous = (position - .15).clamp(0.0, 1.0);
      return Semantics(
        label: 'Move magnifier',
        value: '${(position * 100).round()}%',
        increasedValue: '${(next * 100).round()}%',
        onIncrease: position < 1 ? () => move(next) : null,
        decreasedValue: '${(previous * 100).round()}%',
        onDecrease: position > 0 ? () => move(previous) : null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (event) => track(event.localPosition),
          onHorizontalDragUpdate: (event) => track(event.localPosition),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(top: lens.height + 8, bottom: 8),
                child: Center(
                  child: Text(
                    'Drag the lens across this line',
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ),
              Positioned(
                left: travel * position,
                top: 0,
                child: IgnorePointer(
                  child: Magnifier(
                    filmColor: theme.colorScheme.secondary.withValues(
                      alpha: .10,
                    ),
                    shadows: const [],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
});
