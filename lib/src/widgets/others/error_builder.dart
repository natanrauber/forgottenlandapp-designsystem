import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// Error state with an optional reload action (Phase E): themed
/// tokens, the message is a polite live region, and reload is a real
/// 44pt button (keyboard reachable, visible focus) instead of a
/// gesture-only underlined text.
class ErrorBuilder extends StatelessWidget {
  const ErrorBuilder(
    this.text, {
    super.key,
    this.reloadButtonText,
    this.onTapReload,
  });

  final String text;
  final String? reloadButtonText;
  final void Function()? onTapReload;

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 110),
        padding: const EdgeInsets.all(30),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Semantics(
              liveRegion: true,
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.colors.textSecondary),
              ),
            ),
            if (onTapReload != null)
              TextButton(
                onPressed: onTapReload,
                style: TextButton.styleFrom(
                  minimumSize: const Size(44, 44),
                  foregroundColor: context.colors.primary,
                ),
                child: Text(
                  reloadButtonText ?? 'Reload',
                  style: const TextStyle(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
          ],
        ),
      );
}
