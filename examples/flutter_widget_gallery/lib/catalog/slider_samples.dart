import 'package:material_ui/material_ui.dart';

import '../sample_value.dart';
import '../widget_sample.dart';

Widget _labels(
  BuildContext context,
  String label,
  String value, {
  bool endpoints = false,
}) {
  final theme = Theme.of(context);
  final style = endpoints
      ? theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        )
      : theme.textTheme.titleMedium;
  return Row(
    children: [
      Expanded(child: Text(label, style: style)),
      Text(value, style: style),
    ],
  );
}

Widget _sample(
  BuildContext context,
  String constructor,
  String label,
  String value,
  Widget control, {
  bool endpoints = false,
}) => WidgetSample(
  constructor,
  Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _labels(context, label, value),
      Semantics(label: label, child: control),
      if (endpoints) _labels(context, '5 min', '60 min', endpoints: true),
    ],
  ),
);

Widget volumeSlider() => SampleValue(.65, (context, value, change) {
  final percent = '${(value * 100).round()}%';
  return _sample(
    context,
    'Slider',
    'Volume',
    percent,
    Slider(
      value: value,
      label: percent,
      onChanged: change,
      semanticFormatterCallback: (v) => '${(v * 100).round()} percent',
    ),
  );
});

Widget steppedSlider() => SampleValue(25.0, (context, value, change) {
  final minutes = '${value.round()} min';
  return _sample(
    context,
    'Slider · stepped',
    'Focus session',
    minutes,
    Slider(
      value: value,
      min: 5,
      max: 60,
      divisions: 11,
      label: minutes,
      semanticFormatterCallback: (v) => '${v.round()} minutes',
      onChanged: change,
    ),
    endpoints: true,
  );
});

Widget sessionRangeSlider() =>
    SampleValue(const RangeValues(20, 45), (context, values, change) {
      final start = values.start.round();
      final end = values.end.round();
      return _sample(
        context,
        'RangeSlider',
        'Session length',
        '$start–$end min',
        RangeSlider(
          values: values,
          min: 5,
          max: 60,
          divisions: 11,
          labels: RangeLabels('$start min', '$end min'),
          semanticFormatterCallback: (v) => '${v.round()} minutes',
          onChanged: change,
        ),
        endpoints: true,
      );
    });

Widget disabledSlider(BuildContext context) => _sample(
  context,
  'Slider · disabled',
  'Volume',
  '65%',
  const Slider(value: .65, onChanged: null),
);
