import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

class ScrollbarSample extends StatefulWidget {
  const ScrollbarSample({super.key});

  @override
  State<ScrollbarSample> createState() => _ScrollbarSampleState();
}

class _ScrollbarSampleState extends State<ScrollbarSample> {
  final controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    final list = ListView.builder(
      controller: controller,
      primary: false,
      itemCount: 25,
      itemExtent: 44,
      itemBuilder: (_, index) => Center(child: Text('Trail ${index + 1}')),
    );
    return SizedBox(
      height: 180,
      child: RawScrollbar(
        controller: controller,
        thumbVisibility: true,
        thumbColor: Theme.of(context).colorScheme.primary,
        radius: Radius.circular(ThemeGeometry.of(context).radius ?? 4),
        thickness: 6,
        child: list,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
