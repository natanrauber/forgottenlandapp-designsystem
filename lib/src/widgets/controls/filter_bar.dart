import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// Shared sizing math for filter fields (Phase D, 2026-12-13).
///
/// The same formula was copy-pasted into the events, highscores,
/// online and bazaar filter bars: 2 fields across under 460px, 3 under
/// 630px, 4 above, capped at an 800px content width, minus the bar's
/// horizontal padding and the 10px gaps between fields. Bazaar is the
/// only variant (20px padding, some fields 1.5x via [scale]).
/// Centralizing it here changes no widths — the numbers below are
/// exactly the legacy ones, pinned by tests.
abstract final class FilterBarMetrics {
  /// Fields visible across at [screenWidth] before the row scrolls.
  static int columnsFor(double screenWidth) {
    if (screenWidth < AppBreakpoints.legacy460) return 2;
    if (screenWidth < AppBreakpoints.legacy630) return 3;
    return 4;
  }

  /// Width of one filter field at [screenWidth].
  static double fieldWidth(
    double screenWidth, {
    double horizontalPadding = 16,
    double spacing = 10,
    double maxContentWidth = AppBreakpoints.medium,
    double scale = 1,
  }) {
    final int columns = columnsFor(screenWidth);
    final double effective =
        screenWidth < maxContentWidth ? screenWidth : maxContentWidth;
    return scale *
        (effective - horizontalPadding * 2 - spacing * (columns - 1)) /
        columns;
  }
}

/// Filter-bar scaffold (Phase D, 2026-12-13): the shell the events,
/// highscores, online and bazaar filter bars each hand-rolled — an
/// opaque bgDefault token container (no translucent/blurred
/// sticky bar, decided 2026-12-13), an optional full-width [header]
/// (segmented control), a horizontally scrolling row of dropdown
/// [fields] with an optional fixed [trailing] action (info / more
/// filters), and [below] rows the client owns (search field, selected
/// filters summary, last-updated line).
///
/// The scaffold owns only the chrome and spacing; field content,
/// popup extras (PvP/BattlEye/location icons) and controller wiring
/// stay in the client. Field widths come from
/// [FilterBarMetrics.fieldWidth] so every bar sizes alike.
class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    this.fields = const <Widget>[],
    this.header,
    this.below = const <Widget>[],
    this.trailing,
    this.backgroundColor,
    this.useThemedBackground = false,
    this.horizontalPadding = 16,
    this.topSpacing = 11,
    this.bottomSpacing = 12,
    this.headerSpacing = 10,
    this.rowHeight = 53,
  });

  /// Dropdown fields in the scrolling row, in display order.
  final List<Widget> fields;

  /// Full-width control above the field row (segmented control),
  /// padded by [horizontalPadding].
  final Widget? header;

  /// Client-owned rows under the field row (search, summaries),
  /// including their own spacing and padding.
  final List<Widget> below;

  /// Fixed action at the end of the field row (info button, narrow
  /// "more filters" button); it does not scroll with the fields.
  final Widget? trailing;

  /// Bar surface. Null = no surface (bazaar sits directly on the page),
  /// unless [useThemedBackground] is set.
  final Color? backgroundColor;

  /// Use the themed bgDefault token as the bar surface (Phase E:
  /// light/dark aware). Takes precedence over [backgroundColor].
  final bool useThemedBackground;

  final double horizontalPadding;
  final double topSpacing;
  final double bottomSpacing;

  /// Gap between [header] and the field row.
  final double headerSpacing;

  /// Height of the scrolling field row (53 = 48 field + 5 top inset).
  final double rowHeight;

  @override
  Widget build(BuildContext context) => Container(
        decoration: !useThemedBackground && backgroundColor == null
            ? null
            : BoxDecoration(
                color: useThemedBackground
                    ? context.colors.bgDefault
                    : backgroundColor,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (topSpacing > 0) SizedBox(height: topSpacing),
            if (header != null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: header,
              ),
            if (header != null && fields.isNotEmpty)
              SizedBox(height: headerSpacing),
            if (fields.isNotEmpty)
              SizedBox(
                // Grow with text scaling so field labels never clip.
                height: rowHeight *
                    MediaQuery.textScalerOf(context)
                        .scale(1)
                        .clamp(1.0, 1.6),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          5,
                          horizontalPadding,
                          0,
                        ),
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        children: fields,
                      ),
                    ),
                    if (trailing != null) trailing!,
                  ],
                ),
              ),
            ...below,
            if (bottomSpacing > 0) SizedBox(height: bottomSpacing),
          ],
        ),
      );
}
