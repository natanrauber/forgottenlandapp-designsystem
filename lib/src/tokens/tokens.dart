/// Centralized design tokens, only values used by the app:
/// 4pt spacing grid (+ compact 6), concentric radius
/// (card 12 / panel 8 / row 6 = panel - 2 track padding),
/// even 2pt icon scale, type scale 10-20.
class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Between xs and sm; dense rows/gaps.
  static const double compact = 6;
}

class AppRadius {
  /// Cards / filter bars on master.
  static const double card = 12;

  /// Panels (menu, overview sidebar) on master.
  static const double panel = 8;

  /// Menu rows / overview bodies on master.
  static const double row = 6;

  static const double pill = 100;
}

/// Master type scale (MartianMono via appTheme). Sizes only; the font
/// family stays whatever appTheme sets.
class AppTypography {
  static const double small = 10;
  static const double body = 11;
  static const double bodyLarge = 12;
  static const double subtitle = 13;
  static const double title = 14;
  static const double heading = 20;
}

class AppBreakpoints {
  static const double narrow = 600;
  static const double menu = 800;
  static const double sidebar = 1000;
  static const double wide = 1280;
}

/// Even 2pt scale. Inline icons xs-xl, header/default xxl,
/// menu/feature are the home feature-icon bases (resizeBy adjusts
/// optical weight per glyph), empty is reload/empty-state art.
class AppIconSize {
  static const double xs = 12;
  static const double sm = 14;
  static const double md = 16;
  static const double lg = 18;
  static const double xl = 20;
  static const double xxl = 24;
  static const double menu = 22;
  static const double feature = 30;
  static const double empty = 40;
}

/// Shared height for buttons, text fields, dropdowns and segmented
/// controls, so they align when placed side by side.
class AppSize {
  static const double control = 48;
}
