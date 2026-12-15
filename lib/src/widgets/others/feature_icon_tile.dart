import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// Feature icon: a yellow glyph on a theme-aware surface tile —
/// the pre-migration look (2026-12-15: the iOS Settings-style
/// colored tiles read worse than the original yellow icons).
///
/// One component for every feature surface — the mobile home grid
/// (large tile centered in the button) and the desktop sidebar menu
/// (small tile left of the label) — so glyph set, weight and corner
/// radius cannot drift between them. Glyphs stay the consistent
/// Cupertino filled set chosen 2026-12-14; only the colors revert:
/// tile fill is [AppThemeTokens.bgPaper] (white on light, dark paper
/// on dark) with a [AppThemeTokens.surfaceBorder] outline, glyph is
/// [AppThemeTokens.featureIcon] (brand yellow on dark, AA amber on
/// light). Disabled features drop to secondary text color, as
/// before the migration.
///
/// The tile is decorative: the surrounding button/row carries the
/// semantic label, so the glyph is excluded from semantics.
class FeatureIconTile extends StatelessWidget {
  const FeatureIconTile({
    super.key,
    required this.icon,
    @Deprecated('Colored tiles retired 2026-12-15; glyph color comes '
        'from AppThemeTokens.featureIcon. Remove the argument.')
    this.color,
    this.size = 30,
    this.enabled = true,
  });

  final IconData icon;

  /// Former colored-tile fill, ignored. Kept optional so the client
  /// (which pins designsystem master) keeps compiling between the
  /// designsystem merge and its own cleanup.
  final Color? color;

  /// Tile edge length. Corner radius and glyph size scale from it.
  final double size;

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final AppThemeTokens colors = context.colors;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colors.bgPaper,
          borderRadius: BorderRadius.circular(size * 0.24),
          border: Border.all(color: colors.surfaceBorder),
        ),
        child: Icon(
          icon,
          size: size * 0.58,
          color: enabled ? colors.featureIcon : colors.textSecondary,
        ),
      ),
    );
  }
}
