import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/colors.dart';
import '../../theme/tokens.dart';

/// iOS-style sheet presentation (Phase D, 2026-12-13).
///
/// On narrow screens (< [AppBreakpoints.compact]) [child] opens as a
/// modal bottom sheet — solid [AppColors.bgPaper], iOS grouped top
/// corners, drag handle, swipe/barrier/Esc to dismiss. On wider
/// screens the same content opens as a centered dialog, where a sheet
/// would stretch awkwardly. No translucent/blurred surface anywhere
/// (decided 2026-12-13); the barrier is the standard modal scrim.
///
/// Used for the events info text and for the narrow "more filters"
/// sheet. Focus moves into the sheet on open and returns to the
/// control that opened it on close; the close button is a 44pt target
/// with a tooltip/semantics label.
///
/// Analytics: opening emits `component_tap` with component `app_sheet`
/// when [analyticsLabel] is set (snake_case, no personal data).
Future<void> showAppSheet(
  BuildContext context, {
  required String title,
  required Widget child,
  String closeLabel = 'Close',
  String? analyticsLabel,
  double narrowBreakpoint = AppBreakpoints.compact,
}) async {
  if (analyticsLabel != null) {
    DsAnalytics.log('tap', component: 'app_sheet', label: analyticsLabel);
  }
  final FocusNode? previousFocus = FocusManager.instance.primaryFocus;
  final bool narrow = MediaQuery.of(context).size.width < narrowBreakpoint;

  if (narrow) {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.bgPaper,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.iosCard),
        ),
      ),
      builder: (BuildContext sheetContext) => _AppSheetContent(
        title: title,
        closeLabel: closeLabel,
        child: child,
      ),
    );
  } else {
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => _EscapeToClose(
        child: AlertDialog(
          backgroundColor: AppColors.bgPaper,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.iosCard),
          ),
          title: Semantics(header: true, child: Text(title)),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(child: child),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: TextButton.styleFrom(
                minimumSize: const Size(44, 44),
              ),
              child: Text(
                closeLabel,
                style: const TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Return focus to the opener (info / filters button) so keyboard
  // users land back where they were, not at the top of the page.
  if (previousFocus != null && previousFocus.canRequestFocus) {
    previousFocus.requestFocus();
  }
}

/// Bottom-sheet body: drag handle, title row with close button, and
/// the scrollable [child], capped at 85% of the screen height.
class _AppSheetContent extends StatelessWidget {
  const _AppSheetContent({
    required this.title,
    required this.closeLabel,
    required this.child,
  });

  final String title;
  final String closeLabel;
  final Widget child;

  @override
  Widget build(BuildContext context) => _EscapeToClose(
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: ExcludeSemantics(
                    child: Container(
                      width: 36,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.grey3,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.sm,
                    0,
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: AppTypography.title,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: closeLabel,
                        iconSize: AppIconSize.xl,
                        constraints: const BoxConstraints(
                          minWidth: 44,
                          minHeight: 44,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.close,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

/// Esc closes the sheet/dialog even when focus sits on a control
/// inside it (key events bubble up to this ancestor).
class _EscapeToClose extends StatelessWidget {
  const _EscapeToClose({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Focus(
        autofocus: true,
        onKeyEvent: (FocusNode node, KeyEvent event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.escape) {
            Navigator.of(context).pop();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: child,
      );
}
