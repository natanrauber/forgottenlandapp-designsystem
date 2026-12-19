import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';
import 'clickable_container.dart';

/// Shared base for player rows (events, highscores): alternating
/// bgPaper rows, hover, first/last card radius, leading rank/icon.
/// Only leading, content lines and accent colors differ per feature.
class PlayerEntryCard extends StatelessWidget {
  const PlayerEntryCard({
    super.key,
    required this.index,
    required this.itemCount,
    required this.child,
    this.leading,
    this.onTap,
    this.borderColor,
    this.semanticLabel,
  });

  final int index;
  final int itemCount;
  final Widget child;
  final Widget? leading;
  final VoidCallback? onTap;
  final Color? borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final Radius top = Radius.circular(index == 0 ? AppRadius.card : 0);
    final Radius bottom = Radius.circular(index == itemCount - 1 ? AppRadius.card : 0);
    final Widget card = ClickableContainer(
      onTap: onTap,
      padding: EdgeInsets.all(AppSpacing.md),
      color: index.isEven ? context.colors.bgPaper : context.colors.bgPaper.withValues(alpha: 0.5),
      hoverColor: context.colors.bgHover,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: top,
          topRight: top,
          bottomLeft: bottom,
          bottomRight: bottom,
        ),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: leading == null
          ? child
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                leading!,
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: child),
              ],
            ),
    );
    if (semanticLabel == null) return card;
    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: onTap,
      child: ExcludeSemantics(child: card),
    );
  }
}

/// Rank pill leading for highscores rows.
class RankBadge extends StatelessWidget {
  const RankBadge(this.rank, {super.key});

  final String rank;

  @override
  Widget build(BuildContext context) => Container(
        height: 18,
        width: 11 + (rank.length * 7),
        margin: const EdgeInsets.symmetric(vertical: 1),
        padding: const EdgeInsets.all(AppSpacing.xxs),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(),
        ),
        child: Text(
          rank,
          style: const TextStyle(
            fontSize: AppTypography.body,
            height: 14 / 11,
            fontWeight: FontWeight.w600,
            color: AppColors.bgDefault,
          ),
        ),
      );
}
