import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../designsystem.dart';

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
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: colors.textPrimary,
        onError: Colors.white,
        brightness: brightness,
      ),

      scaffoldBackgroundColor: colors.bgDefault,

      iconTheme: const IconThemeData(color: AppColors.primary),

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
          fontSize: 14,
          height: 22 / 14,
          fontWeight: FontWeight.w400,
          color: colors.textPrimary,
        ),

        bodyMedium: TextStyle(
          fontSize: 11,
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
        fillColor: colors.bgPaper,
        alignLabelWithHint: true,
        labelStyle: TextStyle(color: AppColors.primary),
        floatingLabelStyle: TextStyle(color: AppColors.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: colors.bgPaper),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: colors.bgPaper),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: colors.bgPaper),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: colors.bgPaper),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: AppColors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(color: AppColors.red),
        ),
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
