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
/// 3.44:1 and failed). Interactive tint follows iOS system colors,
/// darkened where the stock value fails AA small text: primary/link
/// systemBlue #007AFF -> #0066D6 (5.42 / 4.86), success systemGreen
/// -> #1C7C34 (5.27), danger systemRed -> #D70015 (5.38), warning/
/// orange systemOrange -> #C93400 (5.28; redder iOS orange, less brown). The legacy darkened-amber
/// primary #8A5A00 read as light brown on light surfaces and was
/// retired 2026-12-13; brand yellow #FFD54F stays only as the solid
/// header fill via [brand]/[onBrand], never text on light surfaces.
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
    this.heatLow = AppColors.yellow,
    this.heatHigh = const Color(0xFFFF6B5E),
    this.dragHandle = AppColors.grey3,
    this.inputBorder = AppColors.bgPaper,
    this.surfaceBorder = AppColors.surfaceBorder,
    this.cardShadowColor = AppColors.cardShadow,
    this.featureIcon = AppColors.primary,
  });

  final Brightness brightness;
  final Color bgDefault;
  final Color bgPaper;
  final Color bgHover;
  final Color textPrimary;
  final Color textSecondary;

  /// Accent for text, icons, borders and selected states (the iOS
  /// tint role). Brand yellow on dark; AA-darkened iOS systemBlue
  /// on light.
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

  /// Yellow-to-red heat scale for value bars (online time): low
  /// values read yellow, high values red, in both themes. The
  /// endpoints double as the value text color, so each passes AA
  /// small-text contrast on its theme's surfaces — light [heatLow]
  /// is a darkened golden yellow (#856A00, 5.17:1 on white) rather
  /// than stock yellow, which is unreadable as text on light.
  final Color heatLow;
  final Color heatHigh;
  final Color dragHandle;
  final Color inputBorder;

  /// Visible card/panel outline (2026-12-14): [separator] alone was
  /// too faint in light mode and cards blended into the page
  /// background. Light is iOS systemGray3 #AEAEB2, dark #48484A —
  /// readable against both [bgPaper] and [bgDefault].
  final Color surfaceBorder;

  /// Soft shadow under cards/panels so surfaces lift off the page
  /// background (and off the photo backdrop) in both themes.
  final Color cardShadowColor;

  /// Feature-menu glyph color (2026-12-15): the pre-migration yellow
  /// icons are back, on a theme-aware [bgPaper] tile instead of the
  /// colored iOS Settings tiles. Dark keeps brand yellow #FFD54F;
  /// light uses amber #9A6200 — stock yellow measures 1.41:1 on
  /// white, this measures 5.10:1 on [bgPaper] and 4.57:1 on
  /// [bgDefault] (AA), while staying recognizably yellow/gold
  /// rather than the retired brown-reading #8A5A00.
  final Color featureIcon;

  /// Shared sidebar [FeaturePreview] fill. Every preview (exp gained,
  /// online time, latest events, rook master, top level, online now)
  /// must read this token — never a per-widget grey — so no preview
  /// can render darker than the others (latest events, 2026-12-14).
  Color get previewFill => bgDefault;

  /// Hover fill for [FeaturePreview]: [previewFill] tinted 14% toward
  /// [textPrimary] (darkens on light, lightens on dark). The previous
  /// 7% tint was indistinguishable on the events preview in a real
  /// screenshot; 14% reads clearly in both themes while staying a
  /// surface tint, not a selected state.
  Color get previewHoverFill =>
      Color.alphaBlend(textPrimary.withValues(alpha: 0.14), previewFill);

  List<BoxShadow> get cardShadow => <BoxShadow>[
        BoxShadow(
          color: cardShadowColor,
          blurRadius: 12,
          offset: const Offset(0, 2),
        ),
      ];

  /// Standard card/panel surface: [bgPaper] fill, visible
  /// [surfaceBorder] outline, soft shadow, iOS card radius.
  /// Nested surfaces inside a panel should use [insetDecoration]
  /// so the two levels do not share one fill.
  BoxDecoration cardDecoration({
    Color? color,
    double radius = AppRadius.iosCard,
    bool shadow = true,
  }) =>
      BoxDecoration(
        color: color ?? bgPaper,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: surfaceBorder),
        boxShadow: shadow ? cardShadow : null,
      );

  /// Inset surface inside a [cardDecoration] panel (menu buttons,
  /// sidebar widgets): [bgDefault] fill so it contrasts with the
  /// panel's [bgPaper], same visible outline, no shadow.
  BoxDecoration insetDecoration({
    Color? color,
    double radius = AppRadius.iosCard,
  }) =>
      BoxDecoration(
        color: color ?? bgDefault,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: surfaceBorder),
      );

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
    primary: Color(0xFF0066D6),
    onPrimary: Color(0xFFFFFFFF),
    // iOS separator is 36% #3C3C43; 14% was nearly invisible.
    separator: Color(0x5C3C3C43),
    segmentedTrack: Color(0xFFE3E3E8),
    segmentedThumb: Color(0xFFFFFFFF),
    link: Color(0xFF0066D6),
    success: Color(0xFF1C7C34),
    danger: Color(0xFFD70015),
    dangerText: Color(0xFFD70015),
    warning: Color(0xFFC93400),
    info: Color(0xFF00696D),
    orangeText: Color(0xFFC93400),
    heatLow: Color(0xFF856A00),
    heatHigh: Color(0xFFD70015),
    dragHandle: Color(0xFFC7C7CC),
    inputBorder: Color(0xFFD1D1D6),
    surfaceBorder: Color(0xFFAEAEB2),
    cardShadowColor: Color(0x1F000000),
    featureIcon: Color(0xFF9A6200),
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
