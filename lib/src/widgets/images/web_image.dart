import 'package:flutter/material.dart';
import '../../theme/tokens.dart';

class WebImage extends StatelessWidget {
  const WebImage(
    this.src, {
    this.fit = BoxFit.contain,
    this.height,
    this.width,
    this.borderRadius = BorderRadius.zero,
    this.borderThickness = 0,
    this.borderColor,
    this.backgroundColor,
    this.semanticLabel,
  });

  final String? src;
  final BoxFit fit;
  final double? height;
  final double? width;
  final BorderRadiusGeometry borderRadius;
  final double borderThickness;
  /// Null = themed bgDefault token.
  final Color? borderColor;
  final Color? backgroundColor;

  /// Alt text for meaningful images (creature/NPC sprites);
  /// null = decorative, excluded from semantics.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final Widget image = Container(
        padding: EdgeInsets.all(borderThickness),
        height: height,
        width: _width,
        decoration: BoxDecoration(
          color: borderColor ?? context.colors.bgDefault,
          borderRadius: borderRadius,
        ),
        child: ClipRRect(
          borderRadius: borderRadius,
          child: src == null
              ? _placeHolder(context)
              : ColoredBox(
                  color: backgroundColor ?? context.colors.bgDefault,
                  child: Image.network(
                    src!,
                    fit: fit,
                    semanticLabel: semanticLabel,
                    excludeFromSemantics: semanticLabel == null,
                  ),
                ),
        ),
      );
    return image;
  }

  double? get _width {
    if (width != null) return width;
    if (height != null) return (16 / 9) * (height! - borderThickness);
    return null;
  }

  Widget _placeHolder(BuildContext context) => Center(
        child: Container(
          color: context.colors.bgDefault,
        ),
      );
}
