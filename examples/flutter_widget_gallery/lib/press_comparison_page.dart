import 'package:material_ui/material_ui.dart';

import 'motion/press_samples.dart';

class PressComparisonPage extends StatelessWidget {
  const PressComparisonPage({super.key, required this.onThemeChanged});

  final ValueChanged<Brightness> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Press feedback'),
        actions: [
          IconButton(
            tooltip: isLight ? 'Switch to dark mode' : 'Switch to light mode',
            icon: Icon(
              isLight ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            onPressed: () => onThemeChanged(theme.brightness),
          ),
        ],
      ),
      body: const PressSamples(),
    );
  }
}
