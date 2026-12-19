import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class ErrorBuilder extends StatelessWidget {
  const ErrorBuilder(this.text, {super.key, this.reloadButtonText, this.onTapReload});

  final String text;
  final String? reloadButtonText;
  final void Function()? onTapReload;

  @override
  Widget build(BuildContext context) => Container(
        height: 110,
        padding: const EdgeInsets.all(30),
        alignment: Alignment.center,
        child: Column(
          children: <Widget>[
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.colors.textSecondary,
              ),
            ),
            if (onTapReload != null)
              SelectionContainer.disabled(child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: onTapReload,
                  child: Text(
                    reloadButtonText ?? 'Reload',
                    style: const TextStyle(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                    ),
                  ),
                ),
              )),
          ],
        ),
      );
}
