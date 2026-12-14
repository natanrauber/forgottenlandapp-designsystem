import 'package:flutter/material.dart';

import '../../theme/tokens.dart';
import '../others/better_text.dart';
import '../others/clickable_container.dart';
import '../others/shimmer_loading.dart';
import '../states/section_header.dart';

/// One row of a [FeaturePreview]: a leading slot (rank, type icon or
/// online dot), a primary [title] (character name), an optional
/// [secondary] text (world), and a trailing value — plain [valueText]
/// in [valueColor], or a [valueWidget] override for rich values —
/// optionally preceded by [valueLeading] (e.g. an in-progress clock)
/// and underlined by a value [barFraction]/[barColor] bar.
///
/// Rows paint no fill of their own: the preview shell owns the surface
/// color, so hover/focus fills show through every row and the rounded
/// outline is never covered by square row corners.
class FeaturePreviewRow {
  const FeaturePreviewRow({
    required this.title,
    this.leading,
    this.leadingSpacing = AppSpacing.xxs,
    this.secondary,
    this.valueText,
    this.valueColor,
    this.valueWidget,
    this.valueLeading,
    this.valueSpacing = AppSpacing.xxs,
    this.barFraction,
    this.barColor,
  });

  /// Rank text, event type icon, online dot, ... Client-supplied so
  /// domain glyphs (and app-state wrappers) stay in the client.
  final Widget? leading;

  /// Gap between [leading] and [title].
  final double leadingSpacing;

  final String title;

  /// Secondary text after the title (world). Null hides it; callers
  /// decide by breakpoint whether to pass it.
  final String? secondary;

  final String? valueText;

  /// Semantic value/bar color; null = link token.
  final Color? valueColor;

  /// Rich value override (e.g. tagged [BetterText]); wins over
  /// [valueText].
  final Widget? valueWidget;

  /// Small marker before the value (in-progress clock).
  final Widget? valueLeading;

  /// Gap before the value when there is no [secondary]; with a
  /// secondary the value sits [AppSpacing.legacy10] past it, matching
  /// the ranked previews.
  final double valueSpacing;

  /// 0..1 bar under the row; null = no bar.
  final double? barFraction;
  final Color? barColor;
}

/// Shared sidebar feature preview: section header plus one tappable
/// inset card of compact rows (exp gained, online time, latest
/// events, rook master, top level, online now). Every preview renders
/// through this component so the shell — shared [AppThemeTokens.previewFill]
/// fill, visible outline, iOS card radius, hover/focus
/// fill, click cursor, semantics and analytics — is identical; only
/// the row data differs.
///
/// The whole body is one tap target when [enabled]; a disabled body
/// (online now with data, whose only action is its footer button)
/// shows no hover and leaves inner controls reachable. Loading and
/// empty states pass [stateChild] instead of [rows]/[footer].
///
/// Hover is a visible fill change in both themes via
/// [AppThemeTokens.previewHoverFill] (14% toward the primary text
/// color; the earlier 7% tint was indistinguishable on the latest
/// events preview), animated with [AppMotion] so reduced motion
/// collapses it to an instant swap. Base and hover fills come only
/// from those shared tokens, so every preview matches exactly.
class FeaturePreview extends StatelessWidget {
  const FeaturePreview({
    super.key,
    required this.title,
    this.headerTrailing,
    this.onHeaderTap,
    this.headerSelectable = true,
    this.rows = const <FeaturePreviewRow>[],
    this.footer,
    this.stateChild,
    this.isLoading = false,
    this.enabled = true,
    this.onTap,
    this.semanticLabel,
    this.analyticsLabel,
    this.bodyHeight,
    this.bodyPadding = EdgeInsets.zero,
    this.alignment = Alignment.centerLeft,
    this.rowHeight = 30,
    this.rowPadding =
        const EdgeInsets.symmetric(vertical: 3, horizontal: AppSpacing.md),
    this.rowSpacing = 0,
    this.separatorAfterLastRow = false,
  });

  final String title;

  /// Header action (events info button).
  final Widget? headerTrailing;
  final VoidCallback? onHeaderTap;
  final bool headerSelectable;

  final List<FeaturePreviewRow> rows;

  /// Below the rows, pushed to the body bottom (online now's
  /// "See all" button).
  final Widget? footer;

  /// Loading/empty/reload content replacing rows and footer.
  final Widget? stateChild;

  /// Shimmer while loading (the state child shows the spinner).
  final bool isLoading;

  /// Body tap target active. Disabled = no hover, no cursor, inner
  /// controls (footer) stay reachable.
  final bool enabled;
  final VoidCallback? onTap;

  /// One button node describing title + rows; null leaves the
  /// subtree's own semantics (and footer) reachable.
  final String? semanticLabel;
  final String? analyticsLabel;

  final double? bodyHeight;
  final EdgeInsetsGeometry bodyPadding;
  final AlignmentGeometry alignment;

  /// Fixed row height so previews line up; callers scale it with
  /// text scaling.
  final double rowHeight;
  final EdgeInsetsGeometry rowPadding;

  /// Gap after each row (online now's airier list).
  final double rowSpacing;

  /// Hairline under the last row too (online now, before its footer).
  final bool separatorAfterLastRow;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SectionHeader(
            title: title,
            trailing: headerTrailing,
            onTap: onHeaderTap,
            selectable: headerSelectable,
          ),
          const SizedBox(height: AppSpacing.legacy3),
          _body(context),
        ],
      );

  Widget _body(BuildContext context) {
    final AppThemeTokens colors = context.colors;
    final Color fill = colors.previewFill;
    return ShimmerLoading(
      isLoading: isLoading,
      child: ClickableContainer(
        enabled: enabled,
        onTap: onTap,
        semanticLabel: semanticLabel,
        analyticsLabel: analyticsLabel,
        height: bodyHeight,
        padding: bodyPadding,
        alignment: alignment,
        color: fill,
        hoverColor: colors.previewHoverFill,
        // Inset (no shadow): previews sit inside the sidebar panel;
        // the card shadow darkened the fill's lower edge and made
        // the events preview read darker grey than its neighbours.
        decoration: colors.insetDecoration(color: fill),
        child: stateChild ?? _rowsAndFooter(context),
      ),
    );
  }

  Widget _rowsAndFooter(BuildContext context) => Column(
        // Stretch so rows (and their hairlines) span the full card
        // width even when the name/value are short.
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (int i = 0; i < rows.length; i++) ...<Widget>[
            _row(context, rows[i],
                separator: i < rows.length - 1 || separatorAfterLastRow),
            if (rowSpacing > 0) SizedBox(height: rowSpacing),
          ],
          if (footer != null) ...<Widget>[
            Expanded(child: Container()),
            footer!,
          ],
        ],
      );

  Widget _row(
    BuildContext context,
    FeaturePreviewRow row, {
    required bool separator,
  }) {
    final AppThemeTokens colors = context.colors;
    final Widget line = Row(
      children: <Widget>[
        if (row.leading != null) ...<Widget>[
          row.leading!,
          SizedBox(width: row.leadingSpacing),
        ],
        Expanded(
          child: Text(
            row.title,
            maxLines: 1,
            style: TextStyle(
              fontSize: AppTypography.body,
              height: 18 / 13,
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        if (row.secondary != null) ...<Widget>[
          const SizedBox(width: AppSpacing.xxs),
          Text(
            row.secondary!,
            style: TextStyle(
              fontSize: AppTypography.body,
              height: 18 / 13,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(width: AppSpacing.legacy10),
        ] else
          SizedBox(width: row.valueSpacing),
        if (row.valueLeading != null) ...<Widget>[
          row.valueLeading!,
          const SizedBox(width: AppSpacing.xs),
        ],
        row.valueWidget ??
            BetterText(
              row.valueText ?? '',
              selectable: false,
              style: TextStyle(
                fontSize: AppTypography.body,
                height: 18 / 13,
                fontWeight: FontWeight.w600,
                fontFeatures: const <FontFeature>[
                  FontFeature.tabularFigures(),
                ],
                color: row.valueColor ?? colors.link,
                overflow: TextOverflow.ellipsis,
              ),
            ),
      ],
    );
    return Container(
      height: rowHeight,
      padding: rowPadding,
      // No fill: the shell's surface (and its hover tint) shows
      // through; only the hairline is painted here.
      decoration: separator
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(color: colors.separator),
              ),
            )
          : null,
      child: row.barFraction == null
          ? line
          : Column(
              children: <Widget>[
                Expanded(child: line),
                const SizedBox(height: AppSpacing.legacy3),
                _bar(row),
              ],
            ),
    );
  }

  Widget _bar(FeaturePreviewRow row) => SizedBox(
        height: 4,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: row.barFraction!.clamp(0.0, 1.0),
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: row.barColor,
                borderRadius: BorderRadius.circular(AppRadius.xs),
              ),
            ),
          ),
        ),
      );
}
