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
    const TextStyle style = TextStyle(
      fontSize: AppTypography.body,
      height: 22 / 13,
    );
    Widget text = selectable
        ? SelectableText(title, style: style)
        : Text(title, style: style);
    if (onTap != null) {
      text = InkWell(onTap: onTap, child: text);
    }
    return Semantics(
      header: true,
      child: Container(
        height: 22,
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
