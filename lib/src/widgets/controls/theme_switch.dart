import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';

/// Light/dark switch shared by app header and DS portfolio: dark
/// track, primary thumb, sun in light / moon in dark, same style in
/// both themes, hover overlay + track outline.
class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key, required this.isLight, required this.onChanged});

  final bool isLight;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SelectionContainer.disabled(child: Semantics(
        button: true,
        label: 'Toggle light/dark theme',
        child: SizedBox(
          width: 44,
          child: Transform.scale(
            scale: 0.85,
            child: Switch(
              value: isLight,
              onChanged: onChanged,
              thumbColor: const WidgetStatePropertyAll<Color>(AppColors.primary),
              trackColor: WidgetStateProperty.resolveWith<Color>(
                (Set<WidgetState> s) => s.contains(WidgetState.hovered)
                    ? Color.alphaBlend(AppColors.primary.withValues(alpha: 0.25), AppColors.bgDefault)
                    : AppColors.bgDefault,
              ),
              trackOutlineColor: WidgetStateProperty.resolveWith<Color>(
                (Set<WidgetState> s) =>
                    s.contains(WidgetState.hovered) ? AppColors.primary : Colors.transparent,
              ),
              overlayColor: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> s) => s.contains(WidgetState.hovered)
                    ? AppColors.primary.withValues(alpha: 0.18)
                    : null,
              ),
              thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                (Set<WidgetState> s) => Icon(
                  s.contains(WidgetState.selected)
                      ? CupertinoIcons.sun_max_fill
                      : CupertinoIcons.moon_fill,
                  size: AppIconSize.xxl,
                  color: AppColors.bgDefault,
                ),
              ),
            ),
          ),
        ),
      ));
}
