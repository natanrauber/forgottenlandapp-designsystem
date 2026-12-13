import 'package:flutter/material.dart';

/// A small tinted icon badge: a rounded square with [icon] in [color] over
/// a translucent fill of the same color. Used for event types and any other
/// status that needs an at-a-glance mark.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.iconSize = 18,
    this.radius = 10,
    this.semanticLabel,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final double radius;

  /// Alt label when the badge stands alone; null = decorative
  /// (the containing row already announces the status).
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final Widget badge = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Center(
          child: Icon(
            icon,
            color: color,
            size: iconSize,
          ),
        ),
      );
    if (semanticLabel == null) return ExcludeSemantics(child: badge);
    return Semantics(label: semanticLabel, image: true, child: badge);
  }
}
