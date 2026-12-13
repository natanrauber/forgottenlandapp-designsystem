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

/// Brightness-aware semantic color tokens (Phase E, 2026-12-13).
///
/// Decision (2026-12-13): the theme follows the system (light/dark),
/// with solid chrome only — no translucent/blurred iOS 26+ effect.
/// [dark] carries the exact pre-Phase-E palette, so dark mode is
/// unchanged. [light] is the iOS system grouped palette, contrast
/// audited for WCAG AA small text on both [bgPaper] and [bgDefault]:
/// textSecondary #636366 (5.99:1 / 5.37:1; the prepared #8A8A8E was
/// 3.44:1 and failed), primary #8A5A00 (5.93 / 5.31 — brand yellow
/// #FFD54F is 1.41:1 on white, so it stays the solid header/button
/// brand fill via [brand]/[onBrand], never text on light surfaces),
/// link #0B57D0 (6.39 / 5.72), success #137333 (5.95), dangerText
/// #B3261E (6.54), warning #8A5A00, info #00696D (6.48).
///
/// Surfaces read tokens through `context.colors` (see
/// [AppThemeTokensContext]) so a system light/dark flip rebuilds them;
/// the static [AppColors] constants remain as the dark palette source
/// and for non-widget callers, but new UI must not read them directly.
class AppThemeTokens {
  const AppThemeTokens({
    required this.brightness,
    required this.bgDefault,
    required this.bgPaper,
    required this.bgHover,
    required this.textPrimary,
    required this.textSecondary,
    required this.primary,
    this.brand = AppColors.primary,
    this.onBrand = AppColors.bgDefault,
    this.onPrimary = AppColors.bgDefault,
    this.separator = AppColors.separator,
    this.segmentedTrack = AppColors.segmentedTrack,
    this.segmentedThumb = AppColors.segmentedThumb,
    this.link = AppColors.blue,
    this.success = AppColors.success,
    this.danger = AppColors.danger,
    this.dangerText = AppColors.dangerText,
    this.warning = AppColors.warning,
    this.info = AppColors.lightBlue,
    this.orangeText = const Color(0xFFFF9800),
    this.dragHandle = AppColors.grey3,
    this.inputBorder = AppColors.bgPaper,
  });

  final Brightness brightness;
  final Color bgDefault;
  final Color bgPaper;
  final Color bgHover;
  final Color textPrimary;
  final Color textSecondary;

  /// Accent for text, icons, borders and selected states. Brand yellow
  /// on dark; darkened amber on light so it passes AA as small text.
  final Color primary;

  /// Solid brand fill (yellow header bar) in both modes, and the
  /// foreground that sits on it. Never translucent.
  final Color brand;
  final Color onBrand;

  /// Foreground on a [primary]-filled surface (primary button label).
  final Color onPrimary;

  final Color separator;
  final Color segmentedTrack;
  final Color segmentedThumb;
  final Color link;
  final Color success;
  final Color danger;

  /// Danger for small text (see [AppColors.dangerText] for dark).
  final Color dangerText;
  final Color warning;
  final Color info;
  final Color orangeText;
  final Color dragHandle;
  final Color inputBorder;

  /// Visible keyboard focus indicator color.
  Color get focusRing => primary;

  static const AppThemeTokens dark = AppThemeTokens(
    brightness: Brightness.dark,
    bgDefault: AppColors.bgDefault,
    bgPaper: AppColors.bgPaper,
    bgHover: AppColors.bgHover,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    primary: AppColors.primary,
  );

  /// iOS system grouped light palette, contrast-audited (see class doc).
  static const AppThemeTokens light = AppThemeTokens(
    brightness: Brightness.light,
    bgDefault: Color(0xFFF2F2F7),
    bgPaper: Color(0xFFFFFFFF),
    bgHover: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF1C1C1E),
    textSecondary: Color(0xFF636366),
    primary: Color(0xFF8A5A00),
    onPrimary: Color(0xFFFFFFFF),
    separator: Color(0x243C3C43),
    segmentedTrack: Color(0xFFE3E3E8),
    segmentedThumb: Color(0xFFFFFFFF),
    link: Color(0xFF0B57D0),
    success: Color(0xFF137333),
    danger: Color(0xFFB3261E),
    dangerText: Color(0xFFB3261E),
    warning: Color(0xFF8A5A00),
    info: Color(0xFF00696D),
    orangeText: Color(0xFFBF360C),
    dragHandle: Color(0xFFC7C7CC),
    inputBorder: Color(0xFFD1D1D6),
  );

  static AppThemeTokens forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// Tokens for the ambient theme brightness.
  static AppThemeTokens of(BuildContext context) =>
      forBrightness(Theme.of(context).brightness);
}

/// `context.colors.bgPaper` — the brightness-aware token lookup every
/// surface should use instead of the static dark [AppColors].
extension AppThemeTokensContext on BuildContext {
  AppThemeTokens get colors => AppThemeTokens.of(this);
}

/// Restrained motion (Phase E): 150-250ms ease-out fades/slides, no
/// bounce, and every duration collapses to zero when the platform
/// asks for reduced motion (`MediaQuery.disableAnimations`, driven by
/// `prefers-reduced-motion` on web).
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration standard = Duration(milliseconds: 250);
  static const Curve curve = Curves.easeOut;

  static bool reducedMotion(BuildContext context) =>
      MediaQuery.of(context).disableAnimations;

  /// [duration] normally, [Duration.zero] under reduced motion.
  static Duration durationFor(BuildContext context, Duration duration) =>
      reducedMotion(context) ? Duration.zero : duration;
}
