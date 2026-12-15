import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';
import 'tokens.dart';

/// App theme for [brightness] (Phase E, 2026-12-13).
///
/// The theme follows the system: the client wires [appLightTheme] +
/// [appDarkTheme] with `ThemeMode.system`. Dark carries the exact
/// pre-Phase-E palette; light is the contrast-audited iOS grouped
/// palette in [AppThemeTokens.light]. Chrome stays solid in both
/// modes — accents are the exact pre-DS master palette in both
/// themes; the yellow brand app bar is opaque, `surfaceTintColor` is
/// transparent everywhere so Material 3 adds no translucent tint, and
/// there is no blur/material effect anywhere (Natan, 2026-12-13).
///
/// Only backgrounds/text/separators differ by brightness.
/// Defaults to dark so existing callers (`appTheme()`) are unchanged.
ThemeData appTheme({Brightness brightness = Brightness.dark}) {
  final AppThemeTokens tokens = AppThemeTokens.forBrightness(brightness);
  final bool isDark = brightness == Brightness.dark;

  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.md)),
        borderSide: BorderSide(color: color, width: width),
      );

  return ThemeData(
    brightness: brightness,
    fontFamily: 'MartianMono',
    primaryColor: tokens.primary,
    primaryColorLight: tokens.primary,
    colorScheme: ColorScheme(
      primary: tokens.primary,
      secondary: tokens.warning,
      surface: tokens.bgDefault,
      error: tokens.dangerText,
      onPrimary: tokens.onPrimary,
      onSecondary: Colors.white,
      onSurface: tokens.textPrimary,
      onError: Colors.white,
      brightness: brightness,
    ),
    scaffoldBackgroundColor: tokens.bgDefault,
    canvasColor: tokens.bgPaper,
    dividerColor: tokens.separator,
    // Keyboard focus must be visible on every control (Phase E a11y):
    // a primary-tinted fill under the focused InkWell/button.
    focusColor: tokens.focusRing.withValues(alpha: 0.18),
    hoverColor: tokens.bgHover,
    splashColor: tokens.bgHover,
    highlightColor: Colors.transparent,
    iconTheme: IconThemeData(color: tokens.primary),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      // Solid yellow brand bar in both modes; no translucent tint.
      backgroundColor: tokens.brand,
      foregroundColor: tokens.onBrand,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: tokens.onBrand),
      actionsIconTheme: IconThemeData(color: tokens.onBrand),
      systemOverlayStyle:
          isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: AppTypography.titleLarge,
        fontWeight: FontWeight.w600,
        color: tokens.textPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: AppTypography.title,
        height: 22 / 16,
        fontWeight: FontWeight.w400,
        color: tokens.textPrimary,
      ),
      titleSmall: TextStyle(
        fontSize: AppTypography.bodyLarge,
        fontWeight: FontWeight.w600,
        color: tokens.textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: AppTypography.bodyLarge,
        height: 22 / 14,
        color: tokens.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: AppTypography.bodyLarge,
        height: 22 / 14,
        fontWeight: FontWeight.w400,
        color: tokens.textPrimary,
      ),
      bodySmall: TextStyle(
        fontSize: AppTypography.bodySmall,
        color: tokens.textSecondary,
      ),
      labelLarge: TextStyle(
        fontSize: AppTypography.bodyLarge,
        fontWeight: FontWeight.w600,
        color: tokens.textPrimary,
      ),
      labelMedium: TextStyle(
        fontSize: AppTypography.bodySmall,
        color: tokens.textSecondary,
      ),
      labelSmall: TextStyle(
        fontSize: AppTypography.caption,
        color: tokens.textSecondary,
      ),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: tokens.primary,
      selectionColor: tokens.primary.withValues(alpha: 0.35),
      selectionHandleColor: tokens.primary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: tokens.bgPaper,
      alignLabelWithHint: true,
      labelStyle: TextStyle(color: tokens.primary),
      floatingLabelStyle: TextStyle(color: tokens.primary),
      hintStyle: TextStyle(color: tokens.textSecondary),
      helperStyle: TextStyle(color: tokens.textSecondary),
      errorStyle: TextStyle(color: tokens.dangerText),
      border: inputBorder(tokens.inputBorder),
      disabledBorder: inputBorder(tokens.inputBorder),
      enabledBorder: inputBorder(tokens.inputBorder),
      // Visible focus ring on fields (was bgPaper = invisible).
      focusedBorder: inputBorder(tokens.focusRing, 2),
      errorBorder: inputBorder(tokens.dangerText),
      focusedErrorBorder: inputBorder(tokens.dangerText, 2),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: tokens.bgPaper,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shadowColor: tokens.cardShadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.iosCard),
        side: BorderSide(color: tokens.surfaceBorder),
      ),
      titleTextStyle: TextStyle(
        fontSize: AppTypography.title,
        fontWeight: FontWeight.w600,
        color: tokens.textPrimary,
      ),
      contentTextStyle: TextStyle(
        fontSize: AppTypography.bodyLarge,
        color: tokens.textPrimary,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: tokens.bgPaper,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shadowColor: tokens.cardShadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.iosCard),
        ),
        side: BorderSide(color: tokens.surfaceBorder),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: tokens.bgPaper,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shadowColor: tokens.cardShadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.iosCard),
        side: BorderSide(color: tokens.surfaceBorder),
      ),
      textStyle: TextStyle(
        fontSize: AppTypography.body,
        color: tokens.textPrimary,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: tokens.bgPaper,
      contentTextStyle: TextStyle(color: tokens.textPrimary),
      actionTextColor: tokens.primary,
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: tokens.bgPaper,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: tokens.surfaceBorder),
        boxShadow: tokens.cardShadow,
      ),
      textStyle: TextStyle(
        fontSize: AppTypography.bodySmall,
        color: tokens.textPrimary,
      ),
    ),
    // Cards must read as surfaces against the page background:
    // visible outline + soft shadow, not elevation-0 flat fill
    // (2026-12-14, light cards blended into bgDefault).
    cardTheme: CardThemeData(
      color: tokens.bgPaper,
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      shadowColor: tokens.cardShadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.iosCard),
        side: BorderSide(color: tokens.surfaceBorder),
      ),
    ),
    dividerTheme: DividerThemeData(
      thickness: 1,
      color: tokens.separator,
    ),
    tabBarTheme: TabBarThemeData(
      dividerColor: tokens.separator,
      labelColor: tokens.primary,
      unselectedLabelColor: tokens.textSecondary,
      indicatorColor: tokens.primary,
    ),
    // 44pt minimum targets on the main Material controls.
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        minimumSize: const Size(44, 44),
        foregroundColor: tokens.textSecondary,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(44, 44),
        foregroundColor: tokens.primary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(44, 44),
        backgroundColor: tokens.primary,
        foregroundColor: tokens.onPrimary,
        surfaceTintColor: Colors.transparent,
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: tokens.textSecondary,
      textColor: tokens.textPrimary,
      minTileHeight: 44,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: AppPageTransitionBuilder(),
        TargetPlatform.iOS: AppPageTransitionBuilder(),
        TargetPlatform.macOS: AppPageTransitionBuilder(),
        TargetPlatform.windows: AppPageTransitionBuilder(),
        TargetPlatform.linux: AppPageTransitionBuilder(),
        TargetPlatform.fuchsia: AppPageTransitionBuilder(),
      },
    ),
  );
}

ThemeData appDarkTheme() => appTheme(brightness: Brightness.dark);

ThemeData appLightTheme() => appTheme(brightness: Brightness.light);

/// Restrained route transition (Phase E): a 250ms ease-out fade with
/// a 2% upward slide, no bounce. Under reduced motion
/// (`MediaQuery.disableAnimations`) the page appears instantly.
class AppPageTransitionBuilder extends PageTransitionsBuilder {
  const AppPageTransitionBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reducedMotion(context)) return child;
    final CurvedAnimation curved = CurvedAnimation(
      parent: animation,
      curve: AppMotion.curve,
      reverseCurve: Curves.easeIn,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.02),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}
