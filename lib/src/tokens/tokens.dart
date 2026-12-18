/// Centralized design tokens at the exact values the pre-migration
/// (master) UI already used. This branch is the no-redesign release
/// line: tokens name existing values, they do not change them.
class AppSpacing {
  static const double xs = 3;
  static const double sm = 5;
  static const double md = 10;
  static const double lg = 12;
  static const double xl = 16;
  static const double xxl = 20;
}

class AppRadius {
  /// Cards / filter bars on master.
  static const double card = 14;

  /// Panels (menu, overview sidebar) on master.
  static const double panel = 8;

  /// Menu rows / overview bodies on master.
  static const double row = 5;
}

/// Master type scale (MartianMono via appTheme). Sizes only; the font
/// family stays whatever appTheme sets.
class AppTypography {
  static const double caption = 9;
  static const double small = 10;
  static const double body = 11;
  static const double bodyLarge = 12;
  static const double title = 14;
}

class AppBreakpoints {
  static const double narrow = 600;
  static const double menu = 800;
  static const double sidebar = 1000;
  static const double wide = 1280;
}

class AppIconSize {
  static const double small = 16;
  static const double medium = 22;
  static const double menu = 26;
}
