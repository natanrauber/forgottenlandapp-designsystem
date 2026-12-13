import 'package:flutter/material.dart';

import '../../theme/colors.dart';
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
              leading!,
              const SizedBox(width: AppSpacing.legacy10),
            ],
            Text(
              message,
              style: const TextStyle(
                fontSize: AppTypography.bodySmall,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
}
