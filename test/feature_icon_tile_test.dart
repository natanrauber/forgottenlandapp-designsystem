import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

double _contrast(Color a, Color b) {
  double luminance(Color c) {
    double channel(double v) =>
        v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4) as double;
    return 0.2126 * channel(c.r) +
        0.7152 * channel(c.g) +
        0.0722 * channel(c.b);
  }

  final double la = luminance(a);
  final double lb = luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  test('yellow feature glyph passes AA on both theme surfaces', () {
    for (final AppThemeTokens tokens in <AppThemeTokens>[
      AppThemeTokens.light,
      AppThemeTokens.dark,
    ]) {
      for (final Color surface in <Color>[tokens.bgPaper, tokens.bgDefault]) {
        expect(
          _contrast(tokens.featureIcon, surface),
          greaterThanOrEqualTo(4.5),
          reason:
              '${tokens.brightness} glyph ${tokens.featureIcon} on $surface',
        );
      }
    }
    // Dark keeps the pre-migration brand yellow exactly.
    expect(AppThemeTokens.dark.featureIcon, AppColors.primary);
  });

  testWidgets('tile is theme surface with yellow glyph; disabled secondary',
      (WidgetTester tester) async {
    for (final Brightness brightness in Brightness.values) {
      final AppThemeTokens tokens = AppThemeTokens.forBrightness(brightness);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: const Scaffold(
            body: Row(
              children: <Widget>[
                FeatureIconTile(icon: CupertinoIcons.bell_fill),
                FeatureIconTile(
                  icon: CupertinoIcons.bell_fill,
                  enabled: false,
                ),
              ],
            ),
          ),
        ),
      );

      final List<Icon> icons =
          tester.widgetList<Icon>(find.byType(Icon)).toList();
      expect(icons, hasLength(2));
      expect(icons[0].color, tokens.featureIcon);
      expect(icons[1].color, tokens.textSecondary);

      final List<Container> tiles = tester
          .widgetList<Container>(find.byType(Container))
          .where((Container c) => c.decoration is BoxDecoration)
          .toList();
      for (final Container tile in tiles) {
        final BoxDecoration decoration = tile.decoration! as BoxDecoration;
        expect(decoration.color, tokens.bgPaper);
        expect(decoration.border, isNotNull);
      }
    }
  });
}
