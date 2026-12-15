import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  test('yellow feature glyph is identical in both themes', () {
    expect(AppThemeTokens.light.featureIcon, AppColors.primary);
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
