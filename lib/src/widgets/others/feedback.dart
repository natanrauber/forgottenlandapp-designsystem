import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';

/// Spinner in the master overview style (secondary grey, half alpha),
/// with a semantics label so assistive tech announces loading.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.label = 'Loading', this.color, this.strokeWidth});

  final String label;
  final Color? color;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) => Semantics(
        label: label,
        liveRegion: true,
        child: CircularProgressIndicator(
          color: color ?? context.colors.textSecondary.withValues(alpha: 0.5),
          strokeWidth: strokeWidth ?? 4,
        ),
      );
}

/// Empty state in the master overview style.
class EmptyState extends StatelessWidget {
  const EmptyState(
      {super.key, this.message = 'Waiting for data...', this.leading});

  final String message;
  final Widget? leading;

  @override
  Widget build(BuildContext context) => Semantics(
        liveRegion: true,
        label: message,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (leading != null) ...<Widget>[
              leading!,
              const SizedBox(width: AppSpacing.legacy10)
            ],
            Text(
              message,
              style: TextStyle(
                  fontSize: AppTypography.bodyLarge,
                  color: context.colors.textSecondary),
            ),
          ],
        ),
      );
}

/// Section title in the master overview style (11px, 22px line).
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        child: Container(
          height: 22,
          padding: const EdgeInsets.only(left: AppSpacing.legacy3),
          child: Row(
            children: <Widget>[
              Expanded(
                child: SelectableText(
                  title,
                  style: const TextStyle(
                      fontSize: AppTypography.body, height: 22 / 11),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      );
}

/// Small live/online dot. Decorative; excluded from semantics.
class LiveDot extends StatelessWidget {
  const LiveDot({super.key, this.color = AppColors.green, this.size = 10});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      );
}
