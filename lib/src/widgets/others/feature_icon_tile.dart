import 'package:flutter/material.dart';

import '../../theme/feature_icon_colors.dart';

/// iOS Settings-style feature icon: a solid semantic-color rounded
/// tile with a white glyph, identical in light and dark mode.
///
/// One component for every feature surface — the mobile home grid
/// (large tile centered in the button) and the desktop sidebar menu
/// (small tile left of the label) — so icon weight, corner radius
/// and glyph color cannot drift between them (2026-12-14 review:
/// mixed Cupertino/FontAwesome/MDI glyphs in plain text color read
/// as neither a set nor a hierarchy).
///
/// The tile is decorative: the surrounding button/row carries the
/// semantic label, so the glyph is excluded from semantics.
class FeatureIconTile extends StatelessWidget {
  const FeatureIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 30,
    this.enabled = true,
  });

  final IconData icon;

  /// Tile fill, from [FeatureIconColors].
  final Color color;

  /// Tile edge length. Corner radius and glyph size scale from it
  /// (iOS Settings: 29pt tile, ~7pt radius, ~17pt glyph).
  final double size;

  /// Disabled features render on [FeatureIconColors.disabled].
  final bool enabled;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: enabled ? color : FeatureIconColors.disabled,
            borderRadius: BorderRadius.circular(size * 0.24),
          ),
          child: Icon(
            icon,
            size: size * 0.58,
            color: Colors.white,
          ),
        ),
      );
}
