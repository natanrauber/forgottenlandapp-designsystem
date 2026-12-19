import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../designsystem.dart';

const OutlineInputBorder _inputBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
  borderSide: BorderSide(color: AppColors.bgPaper),
);
const OutlineInputBorder _inputErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(AppRadius.panel)),
  borderSide: BorderSide(color: AppColors.red),
);

ThemeData appTheme() => ThemeData(
      brightness: Brightness.light,

      fontFamily: 'MartianMono',

      primaryColor: AppColors.primary,
      primaryColorLight: AppColors.primary,

      colorScheme: const ColorScheme(
        primary: AppColors.primary,
        secondary: AppColors.yellow,
        surface: AppColors.bgDefault,
        error: AppColors.red,
        onPrimary: AppColors.white,
        onSecondary: AppColors.white,
        onSurface: AppColors.black,
        onError: AppColors.white,
        brightness: Brightness.light,
      ),

      scaffoldBackgroundColor: AppColors.bgDefault,

      iconTheme: const IconThemeData(color: AppColors.primary),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: AppColors.primary,
      ),

      /// text theme
      textTheme: const TextTheme(
        //
        titleMedium: TextStyle(
          fontSize: AppTypography.title,
          height: 22 / 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),

        bodyMedium: TextStyle(
          fontSize: AppTypography.body,
          height: 22 / 11,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
      ),

      /// selected text
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary,
        selectionHandleColor: AppColors.primary,
      ),

      /// text input
      inputDecorationTheme: const InputDecorationTheme(
        fillColor: AppColors.bgPaper,
        alignLabelWithHint: true,
        labelStyle: TextStyle(color: AppColors.primary),
        floatingLabelStyle: TextStyle(color: AppColors.primary),
        border: _inputBorder,
        disabledBorder: _inputBorder,
        enabledBorder: _inputBorder,
        focusedBorder: _inputBorder,
        errorBorder: _inputErrorBorder,
        focusedErrorBorder: _inputErrorBorder,
      ),

      /// dialog theme
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.panel)),
      ),

      dividerTheme: const DividerThemeData(
        thickness: 1,
        color: AppColors.bgPaper,
      ),
    );
