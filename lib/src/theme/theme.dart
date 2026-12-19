import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../designsystem.dart';

OutlineInputBorder _inputBorder(AppThemeTokens colors) => OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(AppRadius.panel)),
      borderSide:
          BorderSide(color: colors.textSecondary.withValues(alpha: 0.5)),
    );
OutlineInputBorder _inputFocusedBorder(AppThemeTokens colors) =>
    OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(AppRadius.panel)),
      borderSide: const BorderSide(color: AppColors.primary),
    );
const OutlineInputBorder _inputErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
  borderSide: BorderSide(color: AppColors.red),
);

ThemeData appTheme([Brightness brightness = Brightness.dark]) {
  final AppThemeTokens colors =
      brightness == Brightness.light ? AppThemeTokens.light : AppThemeTokens.dark;
  return ThemeData(
      brightness: brightness,
      extensions: <ThemeExtension<dynamic>>[colors],
      fontFamily: 'MartianMono',

      primaryColor: AppColors.primary,
      primaryColorLight: AppColors.primary,

      colorScheme: ColorScheme(
        primary: AppColors.primary,
        secondary: AppColors.yellow,
        surface: colors.bgDefault,
        error: AppColors.red,
        onPrimary: AppColors.black87,
        onSecondary: AppColors.black87,
        onSurface: colors.textPrimary,
        onError: AppColors.white,
        brightness: brightness,
      ),

      scaffoldBackgroundColor: colors.bgDefault,

      iconTheme: const IconThemeData(color: AppColors.primary, size: AppIconSize.xxl),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: AppColors.primary,
      ),

      /// text theme
      textTheme: TextTheme(
        //
        titleMedium: TextStyle(
          fontSize: AppTypography.title,
          height: 22 / 14,
          fontWeight: FontWeight.w400,
          color: colors.textPrimary,
        ),

        bodyMedium: TextStyle(
          fontSize: AppTypography.body,
          height: 22 / 11,
          fontWeight: FontWeight.w400,
          color: colors.textPrimary,
        ),
      ),

      /// selected text
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary,
        selectionHandleColor: AppColors.primary,
      ),

      /// text input
      inputDecorationTheme: InputDecorationTheme(
        constraints: const BoxConstraints(minHeight: AppSize.control),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: (AppSize.control - AppTypography.title) / 2 - 1),
        fillColor: colors.bgDefault,
        alignLabelWithHint: true,
        labelStyle: TextStyle(color: AppColors.primary),
        floatingLabelStyle: TextStyle(color: AppColors.primary),
        border: _inputBorder(colors),
        disabledBorder: _inputBorder(colors),
        enabledBorder: _inputBorder(colors),
        focusedBorder: _inputFocusedBorder(colors),
        errorBorder: _inputErrorBorder,
        focusedErrorBorder: _inputErrorBorder,
      ),

      /// dialog theme
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.panel)),
      ),

      dividerTheme: DividerThemeData(
        thickness: 1,
        color: colors.bgPaper,
      ),
    );
}
