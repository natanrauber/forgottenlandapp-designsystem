import 'package:flutter/material.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/tokens.dart';
import '../../utils/dismiss_keyboard.dart';

/// Primary action button (Phase E): solid primary fill (brand yellow
/// on dark, audited amber on light), a real button for keyboard and
/// screen readers — Tab reaches it, Enter/Space activates, the focus
/// fill is visible — and a 44pt+ target that grows with text scaling
/// instead of clipping its label.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.color,
    this.analyticsLabel,
  });

  final String text;
  final dynamic Function()? onTap;
  final bool isLoading;
  final Color? color;

  /// Distinguishes this instance in `component_tap` events.
  /// Defaults to [text] (also the accessibility label).
  final String? analyticsLabel;

  @override
  Widget build(BuildContext context) {
    final AppThemeTokens colors = context.colors;
    final bool enabled = !isLoading && onTap != null;
    return Semantics(
      container: true,
      button: true,
      enabled: enabled,
      label: isLoading ? '$text, loading' : text,
      onTap: enabled ? () => _handleTap(context) : null,
      child: ExcludeSemantics(
        child: Material(
          color: color ?? colors.primary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: InkWell(
            onTap: enabled ? () => _handleTap(context) : null,
            borderRadius: BorderRadius.circular(AppRadius.md),
            focusColor: colors.onPrimary.withValues(alpha: 0.18),
            hoverColor: colors.onPrimary.withValues(alpha: 0.08),
            splashColor: colors.onPrimary.withValues(alpha: 0.12),
            mouseCursor:
                enabled ? SystemMouseCursors.click : MouseCursor.defer,
            child: Opacity(
              opacity: isLoading ? 0.6 : 1.0,
              child: Container(
                constraints: const BoxConstraints(minHeight: 50),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                alignment: Alignment.center,
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: colors.onPrimary,
                        ),
                      )
                    : Text(
                        text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: AppTypography.bodyLarge,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: colors.onPrimary,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleTap(BuildContext context) {
    if (isLoading) return;
    DsAnalytics.log('tap',
        component: 'primary_button', label: analyticsLabel ?? text);
    dismissKeyboard(context);
    onTap?.call();
  }
}

/// Secondary text button: same keyboard/semantics treatment as
/// [PrimaryButton], 44pt minimum target, label wraps under text
/// scaling instead of clipping.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.text,
    required this.onTap,
    this.analyticsLabel,
  });

  final String text;
  final dynamic Function()? onTap;

  /// Distinguishes this instance in `component_tap` events.
  /// Defaults to [text] (also the accessibility label).
  final String? analyticsLabel;

  @override
  Widget build(BuildContext context) => Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.only(top: 20, bottom: 34),
        child: Semantics(
          container: true,
          button: true,
          enabled: onTap != null,
          label: text,
          onTap: onTap == null ? null : () => _handleTap(context),
          child: ExcludeSemantics(
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: InkWell(
                onTap: onTap == null ? null : () => _handleTap(context),
                borderRadius: BorderRadius.circular(AppRadius.md),
                focusColor: context.colors.focusRing.withValues(alpha: 0.18),
                mouseCursor: onTap == null
                    ? MouseCursor.defer
                    : SystemMouseCursors.click,
                child: Container(
                  constraints:
                      const BoxConstraints(minWidth: 44, minHeight: 44),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  alignment: Alignment.center,
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  void _handleTap(BuildContext context) {
    DsAnalytics.log('tap',
        component: 'secondary_button', label: analyticsLabel ?? text);
    dismissKeyboard(context);
    onTap?.call();
  }
}
