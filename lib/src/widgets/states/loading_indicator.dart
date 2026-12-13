import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// The app's loading spinner, centralized from 14 identical call sites.
/// Default color matches the dominant pattern
/// (`textSecondary` at 50% alpha); pass [color] for the exceptions
/// (splash, npc widget) so visuals stay identical.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    super.key,
    this.color,
  });

  final Color? color;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Loading',
        liveRegion: true,
        child: CircularProgressIndicator(
          color: color ?? context.colors.textSecondary.withValues(alpha: 0.5),
        ),
      );
}
