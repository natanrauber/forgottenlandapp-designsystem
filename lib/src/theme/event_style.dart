import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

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

  /// The color for small text naming an event [type]. Same as [colorFor]
  /// except death, whose red fails AA contrast as text on bgPaper
  /// (3.75:1) and uses [AppColors.dangerText] (6.73:1) instead. Icons,
  /// badges and accent bars keep [colorFor].
  static Color textColorFor(String? type) =>
      type == 'death' ? AppColors.dangerText : colorFor(type);

  /// The icon for an event [type]. Unknown types fall back to a plain dot.
  static IconData iconFor(String? type) {
    switch (type) {
      case 'advancement':
        return MdiIcons.trendingUp;
      case 'death':
        return MdiIcons.skull;
      case 'regression':
        return MdiIcons.trendingDown;
      default:
        return MdiIcons.circle;
    }
  }
}
