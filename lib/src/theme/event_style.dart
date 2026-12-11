import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'colors.dart';

/// Visual identity for a character event type (`advancement`, `death`,
/// `regression`). Centralized here so every surface that shows events —
/// the Events page, the home widget, character history — renders a type
/// the same way: one color and one icon per type.
///
/// * advancement: green + rising trend
/// * death: red + skull
/// * regression: yellow + falling trend
class EventStyle {
  /// The color for an event [type]. Unknown types fall back to secondary text.
  static Color colorFor(String? type) {
    switch (type) {
      case 'advancement':
        return AppColors.success;
      case 'death':
        return AppColors.danger;
      case 'regression':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  /// The icon for an event [type]. Unknown types fall back to a plain dot.
  static IconData iconFor(String? type) {
    switch (type) {
      case 'advancement':
        return FontAwesomeIcons.arrowTrendUp;
      case 'death':
        return FontAwesomeIcons.skull;
      case 'regression':
        return FontAwesomeIcons.arrowTrendDown;
      default:
        return FontAwesomeIcons.circle;
    }
  }
}
