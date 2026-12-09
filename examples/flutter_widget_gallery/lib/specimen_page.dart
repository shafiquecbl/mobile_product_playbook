import 'package:material_ui/material_ui.dart';

import 'specimen.dart';

class SpecimenPage extends StatefulWidget {
  const SpecimenPage({
    super.key,
    required this.item,
    required this.onThemeChanged,
  });
  final Specimen item;
  final ValueChanged<Brightness> onThemeChanged;

  @override
  State<SpecimenPage> createState() => _SpecimenPageState();
}

class _SpecimenPageState extends State<SpecimenPage> {
  int revision = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item.sdkLibrary.label),
        actions: [
          IconButton(
            tooltip: 'Reset example',
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() => revision++),
          ),
          IconButton(
            tooltip: 'Switch brightness',
            icon: Icon(
              theme.brightness == Brightness.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () => widget.onThemeChanged(theme.brightness),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            children: [
              Text(
                widget.item.family,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 6),
              SelectableText(
                widget.item.name,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 28),
              KeyedSubtree(
                key: ValueKey(revision),
                child: Builder(builder: widget.item.build),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
