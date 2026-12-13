import 'package:flutter/material.dart';

import 'colors.dart';

/// Spacing scale. Values tokenize the literals already used across the
/// client (3/10/12 dominate the overview/events surfaces); adopting the
/// tokens changes nothing visually. The 8pt grid (8/16/24) is the target
/// for new UI in the iOS-style phase.
class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Legacy literals kept as named tokens until their surfaces migrate.
  static const double legacy3 = 3;
  static const double legacy6 = 6;
  static const double legacy10 = 10;
}

/// Corner radii. [sm]/[md] are the current de-facto standards (overview
/// previews 5, cards/inputs 8). [iosGrouped]/[iosCard] name the iOS
/// grouped-list direction (10-12) decided 2026-12-13; switching surfaces
/// to them is a later visual phase, not part of tokenization.
class AppRadius {
  static const double xs = 3;
  static const double sm = 5;
  static const double md = 8;
  static const double lg = 10;
  static const double xl = 12;
  static const double pill = 100;

  static const double iosGrouped = 10;
  static const double iosCard = 12;
}

/// Layout breakpoints, tokenizing the magic numbers repeated per file.
/// [compact]/[medium]/[wide] are the canonical three; the legacy values
/// stay named until each surface is audited against them.
class AppBreakpoints {
  static const double compact = 600;
  static const double medium = 800;
  static const double wide = 1000;
  static const double extraWide = 1280;

  static const double legacy380 = 380;
  static const double legacy460 = 460;
  static const double legacy630 = 630;
  static const double legacy856 = 856;
}

/// Type scale tokenizing current usage (MartianMono everywhere for now;
/// typography direction undecided 2026-12-13). Sizes are the literals
/// already in the client: 10/11/12/13/14/16/18.
class AppTypography {
  static const double captionSmall = 10;
  static const double caption = 11;
  static const double bodySmall = 12;
  static const double body = 13;
  static const double bodyLarge = 14;
  static const double title = 16;
  static const double titleLarge = 18;
}

/// Icon sizes tokenizing current usage.
class AppIconSize {
  static const double xs = 13;
  static const double sm = 15;
  static const double md = 16;
  static const double lg = 18;
  static const double xl = 20;
  static const double xxl = 22;
}

/// Brightness-aware semantic color tokens.
///
/// Decision (2026-12-13): the theme will follow the system (light/dark).
/// [dark] carries today's exact palette, so wiring surfaces to these
/// tokens changes nothing visually. [light] is the prepared iOS-style
/// grouped palette; it is NOT wired into [appTheme] yet — flipping theme
/// behavior is a visual phase that needs its own review.
class AppThemeTokens {
  const AppThemeTokens({
    required this.brightness,
    required this.bgDefault,
    required this.bgPaper,
    required this.bgHover,
    required this.textPrimary,
    required this.textSecondary,
    required this.primary,
  });

  final Brightness brightness;
  final Color bgDefault;
  final Color bgPaper;
  final Color bgHover;
  final Color textPrimary;
  final Color textSecondary;
  final Color primary;

  static const AppThemeTokens dark = AppThemeTokens(
    brightness: Brightness.dark,
    bgDefault: AppColors.bgDefault,
    bgPaper: AppColors.bgPaper,
    bgHover: AppColors.bgHover,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    primary: AppColors.primary,
  );

  /// Prepared, not yet active: iOS system grouped light palette.
  static const AppThemeTokens light = AppThemeTokens(
    brightness: Brightness.light,
    bgDefault: Color(0xFFF2F2F7),
    bgPaper: Color(0xFFFFFFFF),
    bgHover: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF000000),
    textSecondary: Color(0xFF8A8A8E),
    primary: AppColors.primary,
  );

  static AppThemeTokens forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}
