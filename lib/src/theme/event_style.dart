import 'package:flutter/cupertino.dart';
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
        return const EventStyle(AppColors.green, CupertinoIcons.arrow_up_right);
      case 'regression':
        return const EventStyle(AppColors.red, CupertinoIcons.arrow_down_right);
      case 'death':
        return EventStyle(AppColors.red, MdiIcons.skull);
      default:
        return const EventStyle(AppColors.textSecondary, CupertinoIcons.circle);
    }
  }
}
