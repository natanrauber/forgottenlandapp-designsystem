import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// Section/preview title row: 22px tall, 13px title, optional trailing
/// action. Tokenizes the identical headers in OverviewWidget and
/// LatestEvents. [selectable] preserves OverviewWidget's SelectableText;
/// [onTap] preserves LatestEvents' tap-to-open title.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onTap,
    this.selectable = false,
  });

  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final TextStyle style = TextStyle(
      fontSize: AppTypography.body,
      height: 22 / 13,
      color: context.colors.textPrimary,
    );
    Widget text = selectable
        ? SelectableText(title, style: style)
        : Text(title, style: style);
    if (onTap != null) {
      text = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          focusColor: context.colors.focusRing.withValues(alpha: 0.18),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Align(alignment: Alignment.centerLeft, child: text),
          ),
        ),
      );
    }
    return Semantics(
      header: true,
      child: Container(
        constraints: const BoxConstraints(minHeight: 22),
        padding: const EdgeInsets.only(left: AppSpacing.legacy3),
        child: trailing == null
            ? text
            : Row(
                children: <Widget>[
                  Expanded(child: text),
                  trailing!,
                ],
              ),
      ),
    );
  }
}
