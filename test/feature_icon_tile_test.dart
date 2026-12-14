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
  test('every feature tile color passes AA with a white glyph', () {
    for (final Color color in FeatureIconColors.all) {
      expect(
        _contrast(Colors.white, color),
        greaterThanOrEqualTo(4.5),
        reason: 'white on $color must measure at least 4.5:1',
      );
    }
    // Distinct colors per feature, no accidental duplicates.
    expect(
      FeatureIconColors.all.toSet(),
      hasLength(FeatureIconColors.all.length),
    );
  });

  testWidgets('tile renders white glyph; disabled goes grey',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: <Widget>[
              FeatureIconTile(
                icon: CupertinoIcons.bell_fill,
                color: FeatureIconColors.events,
              ),
              FeatureIconTile(
                icon: CupertinoIcons.bell_fill,
                color: FeatureIconColors.events,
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
    expect(icons.every((Icon i) => i.color == Colors.white), isTrue);

    final List<Container> tiles = tester
        .widgetList<Container>(find.byType(Container))
        .where((Container c) => c.decoration is BoxDecoration)
        .toList();
    expect(
      (tiles[0].decoration! as BoxDecoration).color,
      FeatureIconColors.events,
    );
    expect(
      (tiles[1].decoration! as BoxDecoration).color,
      FeatureIconColors.disabled,
    );
  });
}
