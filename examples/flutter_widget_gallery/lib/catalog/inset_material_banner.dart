import 'package:material_ui/material_ui.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

/// Keeps the rounded surface around the banner presented by ScaffoldMessenger.
class InsetMaterialBanner extends MaterialBanner {
  InsetMaterialBanner(this.banner, {super.key})
    : super(
        content: banner.content,
        actions: banner.actions,
        elevation: banner.elevation,
      );

  final MaterialBanner banner;

  @override
  InsetMaterialBanner withAnimation(
    Animation<double> newAnimation, {
    Key? fallbackKey,
  }) => InsetMaterialBanner(
    banner.withAnimation(newAnimation),
    key: key ?? fallbackKey,
  );

  @override
  State<InsetMaterialBanner> createState() => _InsetMaterialBannerState();
}

class _InsetMaterialBannerState extends State<InsetMaterialBanner> {
  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: ThemeGeometry.of(context).borderRadiusOr(AppRadius.r16),
        child: widget.banner,
      ),
    ),
  );
}
