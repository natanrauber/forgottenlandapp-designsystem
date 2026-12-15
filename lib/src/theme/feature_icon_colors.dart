import 'package:flutter/material.dart';

/// Former iOS Settings-style feature icon tile fills (2026-12-14),
/// retired 2026-12-15 in favor of yellow glyphs on a theme-aware
/// tile (see FeatureIconTile / AppThemeTokens.featureIcon). Kept
/// only so existing references keep compiling; do not use in new UI.
///
/// Each feature gets one distinct semantic color, identical in light
/// and dark mode (Settings tiles do not flip with appearance), with a
/// white glyph on top. Stock iOS system colors often fail WCAG AA
/// with a white foreground, so every value here is darkened until
/// white-on-tile measures at least 4.5:1 — verified in
/// `feature_icon_tile_test.dart`. Do not lighten a value without
/// re-checking that test.
@Deprecated('Colored feature tiles retired 2026-12-15; use '
    'AppThemeTokens.featureIcon for the yellow glyph.')
class FeatureIconColors {
  static const Color home = Color(0xFF0066D6); // systemBlue, AA
  static const Color highscores = Color(0xFF5E5CE6); // systemIndigo
  static const Color rookMaster = Color(0xFFC93400); // systemOrange, AA
  static const Color expGained = Color(0xFF1C7C34); // systemGreen, AA
  static const Color onlineTime = Color(0xFF007A87); // systemTeal, AA
  static const Color events = Color(0xFFD70015); // systemRed, AA
  static const Color online = Color(0xFF0A7A5C); // systemMint, AA
  static const Color characters = Color(0xFF7D2AE8); // systemPurple, AA
  static const Color bazaar = Color(0xFF9A6200); // systemYellow, AA
  static const Color books = Color(0xFF0040DD); // deep systemBlue
  static const Color npcs = Color(0xFF364FC7); // slate blue
  static const Color creatures = Color(0xFF237032); // forest green
  static const Color about = Color(0xFF636366); // systemGray

  /// Tile fill when the feature flag is off: neutral grey, so a
  /// disabled feature reads disabled in both themes instead of
  /// keeping its brand color at reduced opacity.
  static const Color disabled = Color(0xFF8E8E93); // systemGray2

  /// Every enabled tile color, for contrast auditing.
  static const List<Color> all = <Color>[
    home,
    highscores,
    rookMaster,
    expGained,
    onlineTime,
    events,
    online,
    characters,
    bazaar,
    books,
    npcs,
    creatures,
    about,
  ];
}
