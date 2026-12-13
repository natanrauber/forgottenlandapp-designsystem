import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'tokens.dart';

/// Visual identity for a character event type (`advancement`, `death`,
/// `regression`). Centralized here so every surface that shows events —
/// the Events page, the home widget, character history — renders a type
/// the same way: one color and one icon per type.
///
/// * advancement: green + rising trend
/// * death: red + skull
/// * regression: red + falling trend (same color as death — a level
///   down only happens by dying, so it shares the danger semantic)
class EventStyle {
  /// The color for an event [type]. Unknown types fall back to secondary text.
  static Color colorFor(
    String? type, [
    AppThemeTokens tokens = AppThemeTokens.dark,
  ]) {
    switch (type) {
      case 'advancement':
        return tokens.success;
      case 'death':
      case 'regression':
        return tokens.danger;
      default:
        return tokens.textSecondary;
    }
  }

  /// The color for small text naming an event [type]. Same as [colorFor]
  /// except death/regression, whose red fails AA contrast as text on
  /// bgPaper (3.75:1) and uses the dangerText token (6.73:1) instead.
  /// Icons,
  /// badges and accent bars keep [colorFor]. Pass `context.colors` so
  /// light mode gets its own audited values; the default keeps the
  /// dark palette for non-widget callers.
  static Color textColorFor(
    String? type, [
    AppThemeTokens tokens = AppThemeTokens.dark,
  ]) =>
      type == 'death' || type == 'regression'
          ? tokens.dangerText
          : colorFor(type, tokens);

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
