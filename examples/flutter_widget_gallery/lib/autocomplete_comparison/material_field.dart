import 'package:material_ui/material_ui.dart';

Widget lessonField(FocusNode focus, TextEditingController controller) =>
    Autocomplete<String>(
      focusNode: focus,
      textEditingController: controller,
      optionsBuilder: (value) =>
          const ['Algebra', 'Linear algebra', 'Boolean algebra'].where(
            (lesson) => lesson.toLowerCase().contains(value.text.toLowerCase()),
          ),
    );
