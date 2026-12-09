import 'package:material_ui/material_ui.dart';

import 'package:flutter/rendering.dart' show OverflowBoxFit;

import '../sample_value.dart';

Widget collectionStepper(BuildContext context) => SampleValue(1, (
  context,
  current,
  select,
) {
  final theme = Theme.of(context);
  final colors = theme.colorScheme;
  final line = colors.outlineVariant.withValues(alpha: .65);
  const titles = ['Choose collection', 'Review details', 'Finish'];

  final stepper = Stepper(
    currentStep: current,
    physics: const NeverScrollableScrollPhysics(),
    connectorColor: WidgetStatePropertyAll(line),
    connectorThickness: 1,
    stepIconWidth: 28,
    stepIconHeight: 28,
    stepIconMargin: EdgeInsets.zero,
    contentPadding: const EdgeInsetsDirectional.fromSTEB(64, 0, 16, 8),
    stepIconBuilder: (index, state) => state == StepState.complete
        ? Icon(Icons.check_rounded, size: 18, color: colors.onPrimary)
        : null,
    onStepTapped: select,
    onStepCancel: current == 0 ? null : () => select(current - 1),
    onStepContinue: () => select((current + 1) % titles.length),
    controlsBuilder: (_, details) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Wrap(
          spacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton(
              onPressed: details.onStepCancel,
              child: const Text('Back'),
            ),
            FilledButton(
              onPressed: details.onStepContinue,
              child: Text(details.stepIndex == 2 ? 'Start again' : 'Continue'),
            ),
          ],
        ),
      ),
    ),
    steps: [
      for (final (index, title) in titles.indexed)
        Step(
          title: Text(title, style: theme.textTheme.titleMedium),
          subtitle: index == 0 && current > 0
              ? const Text('Field studies')
              : null,
          isActive: index <= current,
          state: index < current ? StepState.complete : StepState.indexed,
          stepStyle: StepStyle(
            color: index <= current
                ? colors.primary
                : theme.scaffoldBackgroundColor,
            border: index > current
                ? Border.all(color: colors.outlineVariant)
                : null,
            indexStyle: theme.textTheme.labelLarge?.copyWith(
              color: index <= current
                  ? colors.onPrimary
                  : colors.onSurfaceVariant,
            ),
          ),
          content: index == 1
              ? const Card(
                  child: ListTile(
                    title: Text('Field studies'),
                    subtitle: Text('12 lessons'),
                  ),
                )
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    index == 0
                        ? 'Collection: Field studies'
                        : 'Your review is complete.',
                  ),
                ),
        ),
    ],
  );

  // The native body connector has a fixed 24 dp leading inset. Shift the
  // whole control together so its line, markers and touch targets stay aligned.
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth + 24;
      return ClipRect(
        child: OverflowBox(
          fit: OverflowBoxFit.deferToChild,
          alignment: AlignmentDirectional.centerEnd,
          minWidth: width,
          maxWidth: width,
          child: stepper,
        ),
      );
    },
  );
});
