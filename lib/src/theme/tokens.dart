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
/// Only backgrounds, text and separators differ by theme. Accents are
/// one unified palette (2026-12-15) picked to read well on both
/// light and dark surfaces — neither the muddy AA-darkened light
/// variants nor the exact bright dark hues (yellow #FFD54F is
/// 1.41:1 on white): green #2E9E4F, red #E5484D, orange #DE7A00,
/// yellow/gold #B8860B, blue #2F7DE1, info #1597A5. Each measures
/// roughly 2.7:1 or better on every theme surface; AA 4.5:1 on
/// both white and dark paper is impossible for a single value.
/// Brand yellow #FFD54F remains the solid header fill ([brand]).
///
/// Surfaces read tokens through `context.colors` (see
/// [AppThemeTokensContext]) so a system light/dark flip rebuilds them;
/// the static [AppColors] constants remain the accent source and for
/// non-widget callers, but new UI must not read them directly.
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
    this.onPrimary = const Color(0xFFFFFFFF),
    this.separator = AppColors.separator,
    this.segmentedTrack = AppColors.segmentedTrack,
    this.segmentedThumb = AppColors.segmentedThumb,
    this.link = AppColors.blue,
    this.success = AppColors.success,
    this.danger = AppColors.danger,
    this.dangerText = AppColors.dangerText,
    this.warning = AppColors.warning,
    this.info = AppColors.lightBlue,
    this.orangeText = AppColors.orange,
    this.heatLow = AppColors.yellow,
    this.heatHigh = AppColors.red,
    this.dragHandle = AppColors.grey3,
    this.inputBorder = AppColors.bgPaper,
    this.surfaceBorder = AppColors.surfaceBorder,
    this.cardShadowColor = AppColors.cardShadow,
    this.featureIcon = AppColors.yellow,
  });

  final Brightness brightness;
  final Color bgDefault;
  final Color bgPaper;
  final Color bgHover;
  final Color textPrimary;
  final Color textSecondary;

  /// Accent for text, icons, borders and selected states (the iOS
  /// tint role): unified blue #2F7DE1 in both themes, same as [link].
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

  /// Danger for small text: same unified red as [danger].
  final Color dangerText;
  final Color warning;
  final Color info;
  final Color orangeText;

  /// Yellow-to-red heat scale for value bars (online time), through
  /// orange at mid values. Identical endpoints in both themes
  /// (#B8860B -> #E5484D, 2026-12-15).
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
  /// colored iOS Settings tiles. Unified gold #B8860B in both
  /// themes — readable on white and dark paper, unlike brand
  /// yellow #FFD54F (1.41:1 on white).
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
    primary: AppColors.blue,
  );

  /// iOS system grouped light surfaces/text; accents inherit the
  /// unified palette from the constructor defaults.
  static const AppThemeTokens light = AppThemeTokens(
    brightness: Brightness.light,
    bgDefault: Color(0xFFF2F2F7),
    bgPaper: Color(0xFFFFFFFF),
    bgHover: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF1C1C1E),
    textSecondary: Color(0xFF636366),
    primary: AppColors.blue,
    onPrimary: Color(0xFFFFFFFF),
    // iOS separator is 36% #3C3C43; 14% was nearly invisible.
    separator: Color(0x5C3C3C43),
    segmentedTrack: Color(0xFFE3E3E8),
    segmentedThumb: Color(0xFFFFFFFF),
    dragHandle: Color(0xFFC7C7CC),
    inputBorder: Color(0xFFD1D1D6),
    surfaceBorder: Color(0xFFAEAEB2),
    cardShadowColor: Color(0x1F000000),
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
