import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

// RadioMenuButton fixes its leading slot at 18 dp. Supply the foreground at
// the shared diameter while the SDK menu button owns focus and activation.
RadioMenuButton<T> radioMenuOption<T>({
  required T value,
  required T groupValue,
  required ValueChanged<T?> onChanged,
  required Widget label,
}) => RadioMenuButton<T>(
  value: value,
  groupValue: groupValue,
  onChanged: onChanged,
  style: ButtonStyle(
    foregroundBuilder: (_, states, child) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeFocus(
          child: IgnorePointer(
            child: SizedBox.square(
              dimension: radioDiameter,
              child: Transform.scale(
                scale: radioPaintScale,
                transformHitTests: false,
                child: RadioGroup<T>(
                  groupValue: groupValue,
                  onChanged: onChanged,
                  child: Radio<T>(value: value),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(child: label),
      ],
    ),
  ),
  child: label,
);
