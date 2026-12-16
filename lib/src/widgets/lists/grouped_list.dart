import 'package:flutter/material.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/tokens.dart';

/// iOS-style grouped inset list row shell (Phase C, 2026-12-13).
///
/// One row of a grouped list: bgPaper token surface, iOS grouped
/// corner radius ([AppRadius.iosCard]) on the first/last row only, a
/// hairline separator inset from the leading edge on every row but the
/// last, and a hover/focus fill on tappable rows. Surfaces stay opaque —
/// no translucent/blurred effect (decided 2026-12-13).
///
/// The shell owns only the list chrome; the client passes its domain
/// content as [child] (leading sprite/badge, title/subtitle rows,
/// trailing amounts). Position comes from [isFirst]/[isLast] so
/// `ListView.builder` call sites can use the row directly; static lists
/// can use [GroupedList], which assigns position automatically.
///
/// Semantics: with [semanticLabel] the row is a single node (button role
/// when tappable) reading that label, and the visual subtree is excluded
/// — use it for display rows whose content is fully described by the
/// label. Without it, a tappable row merges its child semantics into
/// the single button node, while a non-tappable row leaves child
/// semantics untouched so inner controls (expandable cards, trailing
/// buttons) stay individually reachable instead of being swallowed
/// into one merged node. Rows containing their own controls should
/// leave [onTap]/[semanticLabel] unset and let the inner controls speak.
///
/// Analytics: taps emit `component_tap` with component
/// `grouped_list_row` when [analyticsLabel] is set (snake_case, no
/// personal data), matching the other DS components.
class GroupedListRow extends StatelessWidget {
  const GroupedListRow({
    super.key,
    required this.child,
    this.onTap,
    this.analyticsLabel,
    this.semanticLabel,
    this.isFirst = false,
    this.isLast = false,
    this.showSeparator,
    this.separatorIndent = AppSpacing.md,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.accentColor,
    this.borderColor,
    this.backgroundColor,
    this.hoverColor,
    this.radius = AppRadius.iosCard,
  });

  final Widget child;
  final VoidCallback? onTap;

  /// Client-set analytics label; null = silent tap.
  final String? analyticsLabel;

  /// Merged screen-reader label for the whole row; see class doc.
  final String? semanticLabel;

  final bool isFirst;
  final bool isLast;

  /// Hairline under the row. Defaults to every row except the last.
  final bool? showSeparator;

  /// Leading inset of the hairline, e.g. past a leading sprite/badge so
  /// it aligns with the text column (iOS grouped lists inset this way).
  final double separatorIndent;

  final EdgeInsetsGeometry padding;

  /// Optional 3px accent bar on the leading edge (event type color).
  final Color? accentColor;

  /// Optional outline around the row (e.g. supporter highlight).
  final Color? borderColor;

  /// Null = themed bgPaper/bgHover tokens (light/dark aware).
  final Color? backgroundColor;
  final Color? hoverColor;

  /// Corner radius applied to the outer corners of first/last rows.
  final double radius;

  bool get _separatorVisible => showSeparator ?? !isLast;

  BorderRadius get _borderRadius => BorderRadius.vertical(
        top: isFirst ? Radius.circular(radius) : Radius.zero,
        bottom: isLast ? Radius.circular(radius) : Radius.zero,
      );

  /// Outer outline of the group: sides on every row, top on the
  /// first, bottom on the last, in the visible surfaceBorder token
  /// (separator alone left groups blending into the page). An
  /// explicit [borderColor] outlines the whole row instead.
  BoxBorder _border(AppThemeTokens colors) {
    final BorderSide outline =
        BorderSide(color: borderColor ?? colors.surfaceBorder);
    return Border(
      left: accentColor == null
          ? outline
          : BorderSide(color: accentColor!, width: 3),
      top: isFirst || borderColor != null ? outline : BorderSide.none,
      right: outline,
      bottom: isLast || borderColor != null ? outline : BorderSide.none,
    );
  }

  void _handleTap() {
    if (analyticsLabel != null) {
      DsAnalytics.log(
        'tap',
        component: 'grouped_list_row',
        label: analyticsLabel!,
      );
    }
    onTap?.call();
  }

  /// Copy with list position assigned; used by [GroupedList].
  GroupedListRow _positioned({required bool first, required bool last}) =>
      GroupedListRow(
        key: key,
        child: child,
        onTap: onTap,
        analyticsLabel: analyticsLabel,
        semanticLabel: semanticLabel,
        isFirst: first,
        isLast: last,
        showSeparator: showSeparator,
        separatorIndent: separatorIndent,
        padding: padding,
        accentColor: accentColor,
        borderColor: borderColor,
        backgroundColor: backgroundColor,
        hoverColor: hoverColor,
        radius: radius,
      );

  @override
  Widget build(BuildContext context) {
    final AppThemeTokens colors = context.colors;
    final Widget content = Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.bgPaper,
        borderRadius: _borderRadius,
        border: _border(colors),
      ),
      child: ClipRRect(
        borderRadius: _borderRadius,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap == null ? null : _handleTap,
            hoverColor: hoverColor ?? colors.bgHover,
            // Visible keyboard focus, distinct from hover (Phase E).
            focusColor: colors.focusRing.withValues(alpha: 0.18),
            splashColor: hoverColor ?? colors.bgHover,
            highlightColor: Colors.transparent,
            mouseCursor:
                onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Padding(padding: padding, child: child),
                  if (_separatorVisible)
                    Padding(
                      padding: EdgeInsets.only(left: separatorIndent),
                      child: Container(height: 1, color: colors.separator),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (semanticLabel != null) {
      return Semantics(
        container: true,
        button: onTap != null,
        label: semanticLabel,
        onTap: onTap == null ? null : _handleTap,
        child: ExcludeSemantics(child: content),
      );
    }
    // Only a tappable row is itself one control, so only it merges.
    // Merging a non-tappable row would collapse every inner control
    // into a single node and make them unreachable to assistive tech.
    if (onTap != null) return MergeSemantics(child: content);
    return content;
  }
}

/// A static grouped inset list: assigns first/last position (and thus
/// corner radius + separators) to [rows] automatically, with an optional
/// [header] above the group. Paginated/`ListView.builder` surfaces use
/// [GroupedListRow] directly with index-derived position instead.
class GroupedList extends StatelessWidget {
  const GroupedList({
    super.key,
    required this.rows,
    this.header,
  });

  final List<GroupedListRow> rows;
  final Widget? header;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (header != null) ...<Widget>[
            header!,
            const SizedBox(height: AppSpacing.sm),
          ],
          // Shadow under the whole group so it lifts off the page
          // background; rows carry the outline themselves.
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.iosCard),
              boxShadow: context.colors.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                for (int i = 0; i < rows.length; i++)
                  rows[i]
                      ._positioned(first: i == 0, last: i == rows.length - 1),
              ],
            ),
          ),
        ],
      );
}
