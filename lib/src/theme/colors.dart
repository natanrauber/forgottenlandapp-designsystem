import 'package:flutter/material.dart';

/// Accents harmonized with the primary amber: warm-shifted,
/// slightly desaturated replacements for the old material palette,
/// balanced for contrast on both warm surfaces. Primary unchanged.
class AppColors {
  static const Color blue = Color(0xFF4A7FD4);
  static const Color green = Color(0xFF4CAF6D);
  static const Color red = Color(0xFFD94F43);
  static const Color yellow = Color(0xFFF2B33D);
  static const Color lightBlue = Color(0xFF3AA99E);
  static const Color orange = Color(0xFFE07B39);
  static const Color white = Color(0xFFFFFFFF);


  static const Color black = Color(0xFF000000);
  static const Color black87 = Color(0xDD000000);

  static const Color primary = Color(0xFFFFD54F);

  static const Color bgDefault = Color(0xFF171512);
  static const Color bgPaper = Color(0xFF211E1A);
  static const Color bgHover = Color(0xCC2A251E);

  static const Color textPrimary = Color(0xFFF5EFE4);
  static const Color textSecondary = Color(0xFFA79F93);
}

/// Brightness-aware panel/card surfaces and the text on them — the
/// only values that differ between light and dark. Accents, header
/// and background photo stay exactly as master in both themes.
/// Surfaces are warm neutrals matched to the primary amber and the
/// parchment/dark-fantasy app theme: warm charcoal in dark,
/// parchment in light. Primary itself is unchanged.
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.bgDefault,
    required this.bgPaper,
    required this.bgHover,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color bgDefault;
  final Color bgPaper;
  final Color bgHover;
  final Color textPrimary;
  final Color textSecondary;

  static const AppThemeTokens dark = AppThemeTokens(
    bgDefault: AppColors.bgDefault,
    bgPaper: AppColors.bgPaper,
    bgHover: AppColors.bgHover,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
  );

  static const AppThemeTokens light = AppThemeTokens(
    bgDefault: Color(0xFFF5F0E6),
    bgPaper: Color(0xFFFFFDF7),
    bgHover: Color(0xFFEDE4D3),
    textPrimary: Color(0xFF26221C),
    textSecondary: Color(0xFF6F675C),
  );

  @override
  AppThemeTokens copyWith({
    Color? bgDefault,
    Color? bgPaper,
    Color? bgHover,
    Color? textPrimary,
    Color? textSecondary,
  }) =>
      AppThemeTokens(
        bgDefault: bgDefault ?? this.bgDefault,
        bgPaper: bgPaper ?? this.bgPaper,
        bgHover: bgHover ?? this.bgHover,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
      );

  @override
  AppThemeTokens lerp(AppThemeTokens? other, double t) => other == null
      ? this
      : AppThemeTokens(
          bgDefault: Color.lerp(bgDefault, other.bgDefault, t)!,
          bgPaper: Color.lerp(bgPaper, other.bgPaper, t)!,
          bgHover: Color.lerp(bgHover, other.bgHover, t)!,
          textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
          textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
        );
}

extension AppThemeTokensContext on BuildContext {
  AppThemeTokens get colors =>
      Theme.of(this).extension<AppThemeTokens>() ?? AppThemeTokens.dark;
}
