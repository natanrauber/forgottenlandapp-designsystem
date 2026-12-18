import 'package:flutter/material.dart';

class AppColors {
  static const Color blue = Color(0XFF4285F4);
  static const Color green = Color(0xFF3CC13B);
  static const Color red = Color(0xFFDB4437);
  static const Color yellow = Color(0xFFF4B400);
  static const Color lightBlue = Color(0xFF5FF7F7);

  static const Color grey1 = Color(0XFFFAFAFA); // FAFAFA
  static const Color grey2 = Color(0XFFD1D1D1); // D1D1D1
  static const Color grey3 = Color(0XFF5F5F5F); // F5F5F5

  static const Color black = Color(0xFF000000);
  static const Color black05 = Color(0x0C000000);
  static const Color black10 = Color(0x19000000);
  static const Color black20 = Color(0x33000000);
  static const Color black30 = Color(0x4C000000);
  static const Color black40 = Color(0x66000000);
  static const Color black50 = Color(0x7F000000);
  static const Color black60 = Color(0x99000000);
  static const Color black70 = Color(0xB2000000);
  static const Color black80 = Color(0xCC000000);
  static const Color black90 = Color(0xE5000000);

  static const Color primary = Color(0xFFFFD54F);

  static const Color bgDefault = Color(0xFF181819);
  static const Color bgPaper = Color(0xFF212122);
  static const Color bgHover = Color(0xBE141416);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0A0);
}

/// Brightness-aware panel/card surfaces and the text on them — the
/// only values that differ between light and dark. Accents, header
/// and background photo stay exactly as master in both themes.
/// Light surfaces are the iOS grouped values already used on the
/// redesign branch; dark is master verbatim.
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
    bgDefault: Color(0xFFF2F2F7),
    bgPaper: Color(0xFFFFFFFF),
    bgHover: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF1C1C1E),
    textSecondary: Color(0xFF636366),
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
