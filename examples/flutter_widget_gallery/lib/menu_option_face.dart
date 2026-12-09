import 'dart:ui' show SemanticsRole;

import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'sample_value.dart';

// Legacy menu routes paint ink outside the inset row. Keep their original
// behavior until the theme requests shaped faces or visible interaction ink.
bool usesInsetMenuInk(BuildContext context) =>
    ThemeGeometry.of(context).radius != null ||
    (MenuButtonTheme.of(context).style?.overlayColor
                ?.resolve({WidgetState.pressed})
                ?.a ??
            0) >
        0;

PopupMenuItem<T> selectionPopupItem<T>(
  BuildContext context, {
  required T value,
  required T current,
  required String label,
}) {
  final item = usesInsetMenuInk(context)
      ? InsetPopupMenuItem<T>.new
      : PopupMenuItem<T>.new;
  return item(
    value: value,
    padding: EdgeInsets.zero,
    height: popupItemHeight(context),
    child: Semantics(
      selected: current == value,
      child: menuOptionFace(label, selected: current == value),
    ),
  );
}

Widget menuOptionFace(
  String label, {
  required bool selected,
  bool highlighted = false,
  double? minHeight,
}) => SampleValue((hovered: false, pressed: false), (context, pointer, update) {
  final style = MenuButtonTheme.of(context).style;
  final states = <WidgetState>{
    if (selected) WidgetState.selected,
    if (highlighted) WidgetState.focused,
    if (pointer.hovered) WidgetState.hovered,
    if (pointer.pressed) WidgetState.pressed,
    if (Focus.of(context).hasFocus &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional)
      WidgetState.focused,
  };
  final shape =
      style?.shape?.resolve(states) ??
      ThemeGeometry.of(context).shapeOr(const StadiumBorder());
  final fill = style?.backgroundColor?.resolve(states) ?? Colors.transparent;
  final face = MouseRegion(
    onEnter: (_) => update((hovered: true, pressed: pointer.pressed)),
    onExit: (_) => update((hovered: false, pressed: false)),
    child: Material(
      color: pointer.pressed
          ? Color.alphaBlend(
              style?.overlayColor?.resolve(states) ??
                  Theme.of(context).highlightColor,
              fill,
            )
          : fill,
      shape: shape.copyWith(side: style?.side?.resolve(states)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: minHeight ?? popupItemHeight(context),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: style?.foregroundColor?.resolve(states),
                  ),
                ),
              ),
              ?menuCheck(context, selected),
            ],
          ),
        ),
      ),
    ),
  );
  if (!usesInsetMenuInk(context)) return face;
  // The SDK owns activation. Paint its pressed state on the inset face as well.
  return Listener(
    onPointerDown: (_) => update((hovered: pointer.hovered, pressed: true)),
    onPointerUp: (_) => update((hovered: pointer.hovered, pressed: false)),
    onPointerCancel: (_) => update((hovered: pointer.hovered, pressed: false)),
    child: face,
  );
});

// Flutter supplies the menu routes, keyboard traversal and activation. These
// entries share the approved visual selection across its different menu APIs.
const menuPanelStyle = MenuStyle(
  minimumSize: WidgetStatePropertyAll(Size(208, 0)),
);

ButtonStyle menuTriggerStyle(BuildContext context) => ButtonStyle(
  backgroundColor: WidgetStatePropertyAll(Theme.of(context).cardColor),
  minimumSize: const WidgetStatePropertyAll(Size(208, 48)),
  padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20)),
);

ButtonStyle menuEntryStyle(BuildContext context, bool selected) => ButtonStyle(
  minimumSize: const WidgetStatePropertyAll(Size(196, 44)),
  padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
  backgroundColor: selected
      ? WidgetStatePropertyAll(
          MenuButtonTheme.of(context).style?.backgroundColor
              ?.resolve({WidgetState.selected}),
        )
      : null,
);

Widget? menuCheck(BuildContext context, bool selected) => selected
    ? Icon(
        Icons.check_rounded,
        color:
            MenuButtonTheme.of(context).style?.foregroundColor
                ?.resolve({WidgetState.selected}) ??
            Theme.of(context).colorScheme.secondary,
        size: 18,
      )
    : null;

Widget selectedMenuOption(
  BuildContext context,
  String label, {
  required bool selected,
  required VoidCallback onPressed,
}) => Semantics(
  selected: selected,
  child: MenuItemButton(
    style: menuEntryStyle(context, selected),
    trailingIcon: menuCheck(context, selected),
    onPressed: onPressed,
    child: Text(label),
  ),
);

// PopupMenuItem owns the InkWell but does not expose its customBorder.
Widget _clipPopupInk(BuildContext context, Widget child) {
  if (!usesInsetMenuInk(context)) return child;
  return Material(
    type: MaterialType.transparency,
    shape:
        MenuButtonTheme.of(context).style?.shape?.resolve({}) ??
        ThemeGeometry.of(context).shapeOr(const StadiumBorder()),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

class InsetPopupMenuItem<T> extends PopupMenuItem<T> {
  const InsetPopupMenuItem({
    super.key,
    required super.value,
    required super.padding,
    required super.height,
    required super.child,
  });

  @override
  PopupMenuItemState<T, PopupMenuItem<T>> createState() =>
      _InsetPopupState<T>();
}

class _InsetPopupState<T> extends PopupMenuItemState<T, PopupMenuItem<T>> {
  @override
  Widget build(BuildContext context) =>
      _clipPopupInk(context, super.build(context));
}

// The SDK checked entry fixes its check to a leading ListTile slot. Keep the
// popup item behavior and checkbox semantics while presenting the shared row.
class InsetCheckedPopupMenuItem<T> extends CheckedPopupMenuItem<T> {
  const InsetCheckedPopupMenuItem({
    super.key,
    required super.value,
    required super.checked,
    required super.height,
    required super.child,
  }) : super(padding: EdgeInsets.zero);

  @override
  PopupMenuItemState<T, CheckedPopupMenuItem<T>> createState() =>
      _InsetCheckedState<T>();
}

class _InsetCheckedState<T>
    extends PopupMenuItemState<T, CheckedPopupMenuItem<T>> {
  @override
  Widget build(BuildContext context) =>
      _clipPopupInk(context, super.build(context));

  @override
  Widget buildSemantics({required Widget child}) => Semantics(
    role: SemanticsRole.menuItemCheckbox,
    checked: widget.checked,
    enabled: widget.enabled,
    button: true,
    child: child,
  );
}
