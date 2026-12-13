import 'package:flutter/material.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/colors.dart';
import '../../utils/dismiss_keyboard.dart';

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
  Widget build(BuildContext context) => MouseRegion(
        cursor: isLoading ? SystemMouseCursors.basic : SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            if (isLoading) return;
            DsAnalytics.log('tap',
                component: 'primary_button', label: analyticsLabel ?? text);
            dismissKeyboard(context);
            onTap?.call();
          },
          child: Opacity(
            opacity: isLoading ? 0.6 : 1.0,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: color ?? AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: AppColors.bgDefault,
                      ),
                    )
                  : Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1,
                        fontWeight: FontWeight.w700,
                        color: AppColors.bgDefault,
                      ),
                    ),
            ),
          ),
        ),
      );
}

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
        child: GestureDetector(
          onTap: () {
            DsAnalytics.log('tap',
                component: 'secondary_button', label: analyticsLabel ?? text);
            dismissKeyboard(context);
            onTap?.call();
          },
          child: SelectableText(
            text,
            style: const TextStyle(
              height: 1,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
}
