import 'package:flutter/material.dart';

import '../../../designsystem.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.color,
  });

  final String text;
  final dynamic Function()? onTap;
  final bool isLoading;
  final Color? color;

  @override
  Widget build(BuildContext context) => SelectionContainer.disabled(child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            dismissKeyboard(context);
            onTap?.call();
          },
          child: Container(
            height: AppSize.control,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: color ?? AppColors.primary,
              border: Border.all(color: color ?? AppColors.primary),
              borderRadius: BorderRadius.circular(AppRadius.panel),
            ),
            alignment: Alignment.center,
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: LoadingIndicator(color: AppColors.bgDefault, strokeWidth: 3),
                  )
                : Text(
                    text,
                    maxLines: 1,
                    softWrap: false,
                    style: const TextStyle(
                      fontSize: AppTypography.title,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      color: AppColors.bgDefault,
                    ),
                  ),
          ),
        ),
      ));
}

class SecondaryButton extends StatefulWidget {
  const SecondaryButton({
    required this.text,
    required this.onTap,
  });

  final String text;
  final dynamic Function()? onTap;

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) => SelectionContainer.disabled(child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            dismissKeyboard(context);
            widget.onTap?.call();
          },
          child: Container(
            height: AppSize.control,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _hover ? context.colors.bgHover : context.colors.bgDefault,
              border: Border.all(
                  color: context.colors.textSecondary.withValues(alpha: _hover ? 0.8 : 0.5)),
              borderRadius: BorderRadius.circular(AppRadius.panel),
            ),
            child: Text(
              widget.text,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontSize: AppTypography.title,
                height: 1,
                fontWeight: FontWeight.w700,
                color: context.colors.textPrimary,
              ),
            ),
          ),
        ),
      ));
}
