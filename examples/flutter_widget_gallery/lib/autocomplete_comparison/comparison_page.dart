import 'package:material_ui/material_ui.dart';

import 'material_field.dart' as stock;
import 'soft_field.dart' as soft;

class AutocompleteComparisonPage extends StatefulWidget {
  const AutocompleteComparisonPage({super.key, required this.softImport});
  final bool softImport;

  @override
  State<AutocompleteComparisonPage> createState() =>
      _AutocompleteComparisonPageState();
}

class _AutocompleteComparisonPageState
    extends State<AutocompleteComparisonPage> {
  final focus = FocusNode();
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      focus.requestFocus();
      controller.value = const TextEditingValue(
        text: 'al',
        selection: TextSelection.collapsed(offset: 2),
      );
    });
  }

  @override
  void dispose() {
    focus.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Autocomplete')),
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.softImport ? 'Soft UI import' : 'Material import',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            widget.softImport
                ? soft.lessonField(focus, controller)
                : stock.lessonField(focus, controller),
          ],
        ),
      ),
    ),
  );
}
