import 'package:material_ui/material_ui.dart';

class EditableSample extends StatefulWidget {
  const EditableSample({super.key});

  @override
  State<EditableSample> createState() => _EditableSampleState();
}

class _EditableSampleState extends State<EditableSample> {
  final controller = TextEditingController(text: 'Evening ridge');
  final focus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return EditableText(
      controller: controller,
      focusNode: focus,
      style: theme.textTheme.titleLarge!,
      cursorColor: theme.colorScheme.primary,
      backgroundCursorColor: theme.colorScheme.outline,
      selectionColor: theme.colorScheme.primaryContainer,
      textInputAction: TextInputAction.done,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    focus.dispose();
    super.dispose();
  }
}
