import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

double _contrast(Color a, Color b) {
  final double la = a.computeLuminance();
  final double lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  test('dark tokens preserve the pre-Phase-E palette exactly', () {
    expect(AppThemeTokens.dark.bgDefault, AppColors.bgDefault);
    expect(AppThemeTokens.dark.bgPaper, AppColors.bgPaper);
    expect(AppThemeTokens.dark.bgHover, AppColors.bgHover);
    expect(AppThemeTokens.dark.textPrimary, AppColors.textPrimary);
    expect(AppThemeTokens.dark.textSecondary, AppColors.textSecondary);
    expect(AppThemeTokens.dark.primary, AppColors.blue);
    expect(AppThemeTokens.dark.brand, AppColors.primary);
    expect(appTheme().brightness, Brightness.dark);
    expect(appDarkTheme().scaffoldBackgroundColor, AppColors.bgDefault);
  });

  test('light text passes AA; accents unified across themes', () {
    const AppThemeTokens light = AppThemeTokens.light;
    const AppThemeTokens dark = AppThemeTokens.dark;
    for (final Color bg in <Color>[light.bgPaper, light.bgDefault]) {
      expect(_contrast(light.textPrimary, bg), greaterThanOrEqualTo(4.5));
      expect(_contrast(light.textSecondary, bg), greaterThanOrEqualTo(4.5));
    }
    // Explicit 2026-12-15 decision: one accent palette for both
    // themes, chosen to read on light and dark surfaces.
    expect(light.primary, AppColors.blue);
    expect(light.link, dark.link);
    expect(light.success, dark.success);
    expect(light.danger, dark.danger);
    expect(light.dangerText, dark.dangerText);
    expect(light.warning, dark.warning);
    expect(light.info, dark.info);
    expect(light.orangeText, dark.orangeText);
    expect(light.heatLow, dark.heatLow);
    expect(light.heatHigh, dark.heatHigh);
    expect(light.featureIcon, dark.featureIcon);
    expect(_contrast(light.onBrand, light.brand), greaterThanOrEqualTo(4.5));
    for (final Color accent in <Color>[
      light.primary,
      light.success,
      light.danger,
      light.warning,
      light.info,
      light.orangeText,
      light.heatLow,
      light.heatHigh,
      light.featureIcon,
    ]) {
      for (final Color bg in <Color>[
        light.bgPaper,
        light.bgDefault,
        dark.bgPaper,
        dark.bgDefault,
      ]) {
        expect(_contrast(accent, bg), greaterThanOrEqualTo(2.7),
            reason: '$accent on $bg');
      }
    }
  });

  test('dark text tokens pass AA on bgPaper', () {
    const AppThemeTokens dark = AppThemeTokens.dark;
    expect(
        _contrast(dark.textSecondary, dark.bgPaper), greaterThanOrEqualTo(4.5));
    expect(_contrast(dark.primary, dark.bgPaper), greaterThanOrEqualTo(3.5));
    expect(_contrast(dark.link, dark.bgPaper), greaterThanOrEqualTo(3.5));
    expect(_contrast(dark.dangerText, dark.bgPaper), greaterThanOrEqualTo(3.5));
    expect(_contrast(dark.heatLow, dark.bgPaper), greaterThanOrEqualTo(4.5));
    expect(_contrast(dark.heatHigh, dark.bgPaper), greaterThanOrEqualTo(3.5));
    expect(_contrast(dark.onPrimary, dark.primary), greaterThanOrEqualTo(3.5));
  });

  test('chrome is solid brand in both modes, no surface tint', () {
    for (final ThemeData theme in <ThemeData>[
      appLightTheme(),
      appDarkTheme()
    ]) {
      expect(theme.appBarTheme.backgroundColor, AppColors.primary);
      expect(theme.appBarTheme.surfaceTintColor, Colors.transparent);
      expect(theme.appBarTheme.scrolledUnderElevation, 0);
      expect(theme.dialogTheme.surfaceTintColor, Colors.transparent);
      expect(theme.bottomSheetTheme.surfaceTintColor, Colors.transparent);
    }
    expect(appLightTheme().brightness, Brightness.light);
    expect(appLightTheme().scaffoldBackgroundColor,
        AppThemeTokens.light.bgDefault);
  });

  test('surface hierarchy: cards outlined and lifted in both modes', () {
    for (final AppThemeTokens tokens in <AppThemeTokens>[
      AppThemeTokens.light,
      AppThemeTokens.dark,
    ]) {
      // Outline readable against card fill and page background.
      expect(_contrast(tokens.surfaceBorder, tokens.bgPaper),
          greaterThanOrEqualTo(1.5));
      expect(_contrast(tokens.surfaceBorder, tokens.bgDefault),
          greaterThanOrEqualTo(1.5));
      // Card vs inset fills differ, so nested surfaces separate.
      expect(tokens.cardDecoration().color, tokens.bgPaper);
      expect(tokens.insetDecoration().color, tokens.bgDefault);
      expect(tokens.cardDecoration().boxShadow, isNotEmpty);
      expect(tokens.cardDecoration().border, isNotNull);
    }
    // Separator is the iOS-strength hairline, not the faint 14%.
    expect(AppThemeTokens.light.separator.a, greaterThan(0.3));
    expect(AppThemeTokens.dark.separator.a, greaterThan(0.15));
    for (final ThemeData theme in <ThemeData>[
      appLightTheme(),
      appDarkTheme()
    ]) {
      expect(theme.cardTheme.elevation, greaterThan(0));
      expect(theme.cardTheme.shape, isA<RoundedRectangleBorder>());
    }
  });

  test('event style resolves per-brightness tokens', () {
    expect(EventStyle.textColorFor('death'), AppColors.dangerText);
    expect(EventStyle.textColorFor('death', AppThemeTokens.light),
        AppThemeTokens.light.dangerText);
    expect(EventStyle.colorFor('advancement', AppThemeTokens.light),
        AppThemeTokens.light.success);
    expect(EventStyle.colorFor('regression', AppThemeTokens.light),
        AppThemeTokens.light.danger);
    expect(EventStyle.textColorFor('regression', AppThemeTokens.light),
        AppThemeTokens.light.dangerText);
  });

  testWidgets('context.colors follows theme brightness',
      (WidgetTester tester) async {
    late AppThemeTokens seen;
    await tester.pumpWidget(
      MaterialApp(
        theme: appLightTheme(),
        home: Builder(
          builder: (BuildContext context) {
            seen = context.colors;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(seen.brightness, Brightness.light);
    expect(seen.bgPaper, AppThemeTokens.light.bgPaper);
  });

  testWidgets('reduced motion collapses AppMotion durations',
      (WidgetTester tester) async {
    late Duration normal;
    late Duration reduced;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (BuildContext context) {
            normal = AppMotion.durationFor(context, AppMotion.standard);
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: true),
              child: Builder(
                builder: (BuildContext inner) {
                  reduced = AppMotion.durationFor(inner, AppMotion.standard);
                  return const SizedBox();
                },
              ),
            );
          },
        ),
      ),
    );
    expect(normal, AppMotion.standard);
    expect(reduced, Duration.zero);
  });

  testWidgets('primary button is a labeled 44pt+ button in light mode',
      (WidgetTester tester) async {
    int taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: appLightTheme(),
        home: Scaffold(
          body: PrimaryButton(text: 'Sign in', onTap: () => taps++),
        ),
      ),
    );
    expect(tester.getSize(find.bySemanticsLabel('Sign in')).height,
        greaterThanOrEqualTo(44));
    await tester.tap(find.text('Sign in'));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Sign in')),
      matchesSemantics(label: 'Sign in', isButton: true, hasTapAction: true),
    );
  });

  testWidgets('grouped row defaults to themed surface in light mode',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: appLightTheme(),
        home: const Scaffold(
          body: GroupedListRow(
            isFirst: true,
            isLast: true,
            child: Text('row'),
          ),
        ),
      ),
    );
    final Container shell = tester
        .widgetList<Container>(find.byType(Container))
        .firstWhere((Container c) => c.decoration is BoxDecoration);
    expect((shell.decoration! as BoxDecoration).color,
        AppThemeTokens.light.bgPaper);
    expect(tester.getSize(find.text('row')).height, lessThan(44));
  });
}
