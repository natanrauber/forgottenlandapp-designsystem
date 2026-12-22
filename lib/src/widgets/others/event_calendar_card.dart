import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';

/// One presentational calendar row. Domain data (dates, status
/// computation) stays in the client; the DS only renders strings.
class EventCalendarEntry {
  const EventCalendarEntry({
    required this.name,
    required this.detail,
    required this.range,
    required this.status,
    required this.icon,
    required this.color,
  });

  final String name;
  final String detail;
  final String range;
  final String status;
  final IconData icon;
  final Color color;
}

/// Titled panel of two-line event rows (icon + name/detail on the
/// left, range/status on the right), alternating row fills like the
/// overview panels. Renders nothing when [entries] is empty.
class EventCalendarCard extends StatelessWidget {
  const EventCalendarCard({
    super.key,
    required this.title,
    required this.entries,
    this.spacing = AppSpacing.lg,
  });

  final String title;
  final List<EventCalendarEntry> entries;

  /// Gap below the card; omitted entirely when it hides itself.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _title(),
        const SizedBox(height: AppSpacing.xs),
        _body(),
        SizedBox(height: spacing),
      ],
    );
  }

  Widget _title() => Container(
        height: 22,
        padding: const EdgeInsets.only(left: AppSpacing.xs),
        child: SelectableText(
          title,
          style: const TextStyle(
            fontSize: AppTypography.body,
            height: 22 / AppTypography.body,
          ),
        ),
      );

  Widget _body() => ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.panel),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.panel + 1),
            border: Border.all(
              width: 2,
              color: AppColors.textSecondary.withValues(alpha: 0.25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int i = 0; i < entries.length; i++) _item(i, entries[i]),
            ],
          ),
        ),
      );

  Widget _item(int index, EventCalendarEntry entry) => Container(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: index.isOdd ? AppColors.bgPaper : AppColors.bgPaper.withValues(alpha: 0.5),
          borderRadius: index == 0
              ? const BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.panel - 1),
                  topRight: Radius.circular(AppRadius.panel - 1),
                )
              : index == entries.length - 1
                  ? const BorderRadius.only(
                      bottomLeft: Radius.circular(AppRadius.panel - 1),
                      bottomRight: Radius.circular(AppRadius.panel - 1),
                    )
                  : null,
        ),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 18,
              child: Icon(entry.icon, size: 14, color: entry.color),
            ),
            const SizedBox(width: 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    entry.name,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: AppTypography.body,
                      height: 17 / AppTypography.body,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    entry.detail,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: AppTypography.small,
                      height: 15 / AppTypography.small,
                      color: AppColors.textSecondary.withValues(alpha: 0.8),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  entry.range,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: AppTypography.body,
                    height: 17 / AppTypography.body,
                  ),
                ),
                Text(
                  entry.status,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: AppTypography.small,
                    height: 15 / AppTypography.small,
                    color: entry.color,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}
