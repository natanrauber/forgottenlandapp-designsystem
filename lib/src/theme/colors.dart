import 'package:flutter/material.dart';

/// Static palette copied exactly from the pre-DS-migration master
/// colors (client master, DS 3176936, 2025-10-07). Surfaces, text
/// and separators are brightness-aware via [AppThemeTokens]
/// (`context.colors`); accent hues are identical in light and dark,
/// so only backgrounds/text differ by theme (2026-12-15).
class AppColors {
  static const Color blue = Color(0xFF4285F4);
  static const Color green = Color(0xFF3CC13B);
  static const Color red = Color(0xFFDB4437);
  static const Color yellow = Color(0xFFF4B400);
  static const Color lightBlue = Color(0xFF5FF7F7);

  /// Flutter `Colors.orange`, as used by master BetterText `<orange>`.
  static const Color orange = Color(0xFFFF9800);

  /// Semantic colors: use intent, not hue, so a status reads the same
  /// everywhere it appears.
  static const Color success = green;
  static const Color danger = red;
  static const Color warning = yellow;

  /// Danger text uses the master red, same as [danger], in both
  /// themes.
  static const Color dangerText = red;

  /// Hairline separator on dark grouped surfaces (white at 18% —
  /// 10% was nearly invisible, rows read as floating text).
  static const Color separator = Color(0x2EFFFFFF);

  /// Visible outline for cards/panels on dark (iOS systemGray4-ish):
  /// distinct from both [bgPaper] and [bgDefault] so a surface reads
  /// as a surface, not floating text (2026-12-14).
  static const Color surfaceBorder = Color(0xFF48484A);

  /// Card shadow color on dark.
  static const Color cardShadow = Color(0x59000000);

  /// Segmented control surfaces (Phase D): solid iOS-style track and
  /// selected thumb, opaque on both [bgDefault] and [bgPaper]. No
  /// translucent/blurred variant exists by decision (2026-12-13).
  static const Color segmentedTrack = bgPaper;
  static const Color segmentedThumb = Color(0xFF3A3A3C);

  static const Color grey1 = Color(0XFFFAFAFA); // FAFAFA
  static const Color grey2 = Color(0XFFD1D1D1); // D1D1D1
  static const Color grey3 = Color(0XFF5F5F5F); // 5F5F5F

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
