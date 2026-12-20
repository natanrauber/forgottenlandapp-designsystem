import 'package:flutter/cupertino.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';
import '../others/clickable_container.dart';

/// Light/dark switch shared by app header and DS portfolio: dark
/// track, primary thumb, sun in light / moon in dark, same style in
/// both themes. Custom track (not Material Switch) so the thumb
/// keeps real internal spacing: AppSpacing.xs inset from the track
/// edge and a small icon centered in the thumb instead of filling it.
class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key, required this.isLight, required this.onChanged});

  final bool isLight;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        toggled: isLight,
        label: 'Toggle light/dark theme',
        onTap: () => onChanged(!isLight),
        child: ClickableContainer(
          onTap: () => onChanged(!isLight),
          width: AppSize.control + AppSpacing.xs,
          height: AppSpacing.xxxl,
          padding: const EdgeInsets.all(AppSpacing.xs),
          alignment: isLight ? Alignment.centerRight : Alignment.centerLeft,
          color: AppColors.bgDefault,
          hoverColor: Color.alphaBlend(
            AppColors.primary.withValues(alpha: 0.25),
            AppColors.bgDefault,
          ),
          decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill))),
          child: Container(
            width: AppIconSize.xxl,
            height: AppIconSize.xxl,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: Icon(
              isLight ? CupertinoIcons.sun_max_fill : CupertinoIcons.moon_fill,
              size: AppIconSize.sm,
              color: AppColors.bgDefault,
            ),
          ),
        ),
      );
}
