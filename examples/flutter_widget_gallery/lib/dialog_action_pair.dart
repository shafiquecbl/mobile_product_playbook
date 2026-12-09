import 'package:material_ui/material_ui.dart';

class DialogActionPair extends StatelessWidget {
  const DialogActionPair({
    super.key,
    required this.secondary,
    required this.primary,
  });

  final Widget secondary;
  final Widget primary;

  @override
  Widget build(BuildContext context) {
    final stack =
        MediaQuery.sizeOf(context).width < 340 ||
        MediaQuery.textScalerOf(context).scale(16) > 21;
    final themeStyle =
        FilledButtonTheme.of(context).style ?? const ButtonStyle();
    return FilledButtonTheme(
      data: FilledButtonThemeData(
        style: themeStyle.copyWith(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          ),
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 332),
        child: IntrinsicHeight(
          child: Flex(
            direction: stack ? Axis.vertical : Axis.horizontal,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: stack ? 8 : 10,
            children: [
              Expanded(child: stack ? primary : secondary),
              Expanded(child: stack ? secondary : primary),
            ],
          ),
        ),
      ),
    );
  }
}
