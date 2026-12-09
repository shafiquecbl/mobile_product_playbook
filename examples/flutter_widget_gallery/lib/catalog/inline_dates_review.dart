import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;

import '../widget_sample.dart';

class InlineDatesReview extends StatefulWidget {
  const InlineDatesReview({super.key});
  @override
  State<InlineDatesReview> createState() => _InlineDatesReviewState();
}

class _InlineDatesReviewState extends State<InlineDatesReview> {
  static final first = DateTime(2026);
  static final last = DateTime(2030, 12, 31);
  DateTime selected = first;
  void select(DateTime date) {
    if (!DateUtils.isSameDay(date, selected)) setState(() => selected = date);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    return Column(
      children: [
        WidgetSample(
          'CalendarDatePicker',
          LayoutBuilder(
            builder: (context, bounds) {
              // Compensate for the SDK header's 24 dp leading text inset and
              // trailing inset (4 dp plus half the 48–40 dp button difference).
              final width = bounds.maxWidth + 32;
              return SizedBox(
                height: 352 + math.max(0.0, scale - 1) * 120,
                child: OverflowBox(
                  alignment: Alignment.topLeft,
                  fit: OverflowBoxFit.deferToChild,
                  minWidth: width,
                  maxWidth: width,
                  child: Transform.translate(
                    offset: Offset(
                      Directionality.of(context) == TextDirection.ltr
                          ? -24
                          : -8,
                      0,
                    ),
                    child: IconButtonTheme(
                      data: IconButtonThemeData(
                        style: theme.iconButtonTheme.style?.copyWith(
                          minimumSize: const WidgetStatePropertyAll(
                            Size.square(40),
                          ),
                          fixedSize: const WidgetStatePropertyAll(
                            Size.square(40),
                          ),
                          tapTargetSize: MaterialTapTargetSize.padded,
                        ),
                      ),
                      child: CalendarDatePicker(
                        key: ValueKey(selected),
                        initialDate: selected,
                        firstDate: first,
                        lastDate: last,
                        onDateChanged: select,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        WidgetSample(
          'YearPicker',
          DividerTheme(
            data: const DividerThemeData(
              color: Colors.transparent,
              space: 0,
              thickness: 0,
            ),
            child: SizedBox(
              height: 208 * math.max(1, scale),
              child: YearPicker(
                firstDate: first,
                lastDate: last,
                selectedDate: selected,
                onChanged: (date) => select(
                  DateTime(
                    date.year,
                    selected.month,
                    math.min(
                      selected.day,
                      DateUtils.getDaysInMonth(date.year, selected.month),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        WidgetSample(
          'InputDatePickerFormField',
          InputDatePickerFormField(
            initialDate: selected,
            firstDate: first,
            lastDate: last,
            onDateSubmitted: select,
            onDateSaved: select,
          ),
        ),
      ],
    );
  }
}
