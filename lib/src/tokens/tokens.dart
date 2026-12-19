/// Centralized design tokens. Values reviewed for proportion:
/// 4pt spacing grid (legacy aliases normalized onto it), concentric
/// radius (card 12 / panel 8 / row 6 = panel - 2 track padding),
/// even 2pt icon scale, type scale 9-20.
class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const double legacy3 = 4;
  static const double legacy5 = 6;
  static const double legacy6 = 8;
  static const double legacy10 = 12;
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
  static const double caption = 9;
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

class AppIconSize {
  static const double xs = 12;
  static const double sm = 14;
  static const double md = 16;
  static const double lg = 18;
  static const double xl = 20;
  static const double xxl = 22;
  static const double menu = 24;
}
