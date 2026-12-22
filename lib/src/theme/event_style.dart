import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'colors.dart';

/// Colors/icons for character events, using only master palette values:
/// level up green, level down and death red (same red, per product
/// decision), provisional marker blue.
class EventStyle {
  const EventStyle(this.color, this.icon);

  final Color color;
  final IconData icon;

  static EventStyle of(String? type) {
    switch (type) {
      case 'advancement':
        return const EventStyle(AppColors.green, Icons.trending_up);
      case 'regression':
        return const EventStyle(AppColors.red, Icons.trending_down);
      case 'death':
        return EventStyle(AppColors.red, MdiIcons.skull);
      default:
        return const EventStyle(AppColors.textSecondary, Icons.circle_outlined);
    }
  }
}
