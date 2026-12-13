import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// "Waiting for data..." empty state shared by the overview previews.
/// The leading visual stays client-supplied (asset), so the DS does not
/// own app assets; layout/text match the previous hand-rolled rows.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.leading,
    this.message = 'Waiting for data...',
  });

  final Widget? leading;
  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
        liveRegion: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (leading != null) ...<Widget>[
              ExcludeSemantics(child: leading!),
              const SizedBox(width: AppSpacing.legacy10),
            ],
            Flexible(
              child: Text(
                message,
                style: TextStyle(
                  fontSize: AppTypography.bodySmall,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      );
}
