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
  tearDown(() => DsAnalytics.configure(null));

  test('dangerText passes AA for small text on bgPaper', () {
    expect(_contrast(AppColors.dangerText, AppColors.bgPaper),
        greaterThanOrEqualTo(4.5));
    // The icon/accent red it replaces does not.
    expect(_contrast(AppColors.danger, AppColors.bgPaper), lessThan(4.5));
    expect(EventStyle.textColorFor('death'), AppColors.dangerText);
    expect(EventStyle.colorFor('death'), AppColors.danger);
    // Level down shares the death color (it only happens by dying).
    expect(EventStyle.colorFor('regression'), AppColors.danger);
    expect(EventStyle.textColorFor('regression'), AppColors.dangerText);
    expect(EventStyle.textColorFor('advancement'), AppColors.success);
  });

  testWidgets('grouped list assigns first/last radius and separators',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GroupedList(
            header: SectionHeader(title: 'Group'),
            rows: <GroupedListRow>[
              GroupedListRow(child: Text('one')),
              GroupedListRow(child: Text('two')),
              GroupedListRow(child: Text('three')),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Group'), findsOneWidget);
    // Row shells only: every row decoration carries the group
    // outline border. Matching every decorated Container also
    // catches the GroupedList shadow container (PR #30), which is
    // an ancestor of the rows and shifted every index.
    final List<Container> shells = tester
        .widgetList<Container>(find.byType(Container))
        .where((Container c) =>
            c.decoration is BoxDecoration &&
            (c.decoration! as BoxDecoration).border != null)
        .toList();
    expect(shells, hasLength(3));
    // The shadow wrapper itself: one container, card radius on all
    // corners, shadow only (no fill/border of its own).
    final List<Container> shadows = tester
        .widgetList<Container>(find.byType(Container))
        .where((Container c) =>
            c.decoration is BoxDecoration &&
            (c.decoration! as BoxDecoration).boxShadow != null)
        .toList();
    expect(shadows, hasLength(1));
    final BoxDecoration shadowDecoration =
        shadows.single.decoration! as BoxDecoration;
    expect(
      shadowDecoration.borderRadius,
      BorderRadius.circular(AppRadius.iosCard),
    );
    expect(shadowDecoration.color, isNull);
    expect(shadowDecoration.border, isNull);
    final List<BorderRadius> radii = shells
        .map((Container c) => (c.decoration! as BoxDecoration).borderRadius!
            as BorderRadius)
        .toList();
    expect(radii.first.topLeft, const Radius.circular(AppRadius.iosCard));
    expect(radii.first.bottomLeft, Radius.zero);
    expect(radii[1].topLeft, Radius.zero);
    expect(radii[1].bottomLeft, Radius.zero);
    expect(radii.last.topLeft, Radius.zero);
    expect(radii.last.bottomLeft, const Radius.circular(AppRadius.iosCard));
    // One hairline per row except the last.
    final int separators = tester
        .widgetList<Container>(find.byType(Container))
        .where((Container c) => c.color == AppThemeTokens.light.separator)
        .length;
    expect(separators, 2);
  });

  testWidgets('row tap fires onTap and analytics label',
      (WidgetTester tester) async {
    final List<String> events = <String>[];
    DsAnalytics.configure(
      (String name, Map<String, Object> parameters) =>
          events.add('$name:${parameters['component']}:${parameters['label']}'),
    );
    int taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GroupedListRow(
            isFirst: true,
            isLast: true,
            analyticsLabel: 'event_card_death',
            semanticLabel: 'Hero, level 30, death',
            onTap: () => taps++,
            child: const Text('Hero'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Hero'));
    expect(taps, 1);
    expect(events, <String>['component_tap:grouped_list_row:event_card_death']);
    // Single merged semantics node with button role and the label.
    expect(
      tester.getSemantics(find.bySemanticsLabel('Hero, level 30, death')),
      matchesSemantics(
        label: 'Hero, level 30, death',
        isButton: true,
        hasTapAction: true,
      ),
    );
  });
}
