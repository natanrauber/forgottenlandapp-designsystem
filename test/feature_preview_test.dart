import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

Widget _app(Widget child) => MaterialApp(
      home: Scaffold(body: SizedBox(width: 320, child: child)),
    );

FeaturePreview _preview({
  bool enabled = true,
  VoidCallback? onTap,
  Widget? footer,
  Widget? stateChild,
}) =>
    FeaturePreview(
      title: 'Exp gained',
      enabled: enabled,
      onTap: onTap,
      semanticLabel: 'Exp gained: 1. Hero, +10k',
      analyticsLabel: 'sidebar_exp_gained',
      bodyHeight: 150,
      footer: footer,
      stateChild: stateChild,
      rows: const <FeaturePreviewRow>[
        FeaturePreviewRow(
          leading: Text('1.'),
          title: 'Hero',
          secondary: 'Antica',
          valueText: '+10k',
          barFraction: 1,
          barColor: Colors.green,
        ),
        FeaturePreviewRow(
          leading: Icon(Icons.trending_up, size: 13),
          title: 'Villain',
          valueText: '+2 · +5k exp',
          valueLeading: Icon(Icons.schedule, size: 11),
        ),
      ],
    );

void main() {
  tearDown(() => DsAnalytics.configure(null));

  testWidgets('rows render through the shared shell; tap + analytics',
      (WidgetTester tester) async {
    final List<String> events = <String>[];
    DsAnalytics.configure(
      (String name, Map<String, Object> parameters) =>
          events.add('$name:${parameters['component']}:${parameters['label']}'),
    );
    int taps = 0;
    await tester.pumpWidget(_app(_preview(onTap: () => taps++)));

    expect(find.text('Exp gained'), findsOneWidget);
    expect(find.text('Hero'), findsOneWidget);
    expect(find.text('Antica'), findsOneWidget);
    expect(find.text('+10k'), findsOneWidget);
    expect(find.text('+2 · +5k exp'), findsOneWidget);

    // Child clipped to the card radius, outline painted above it:
    // square rows cannot cover the border or poke past the corners.
    final ClipRRect clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
    expect(clip.clipBehavior, Clip.antiAlias);
    expect(clip.borderRadius, BorderRadius.circular(AppRadius.iosCard));
    final AnimatedContainer shell =
        tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    expect((shell.decoration! as BoxDecoration).border, isNull);
    expect(
      (shell.foregroundDecoration! as BoxDecoration).border,
      isNotNull,
    );
    // Rows paint no fill of their own (hover shows through). Scope
    // to the clipped row content: the shell's own fill (the
    // Container AnimatedContainer builds internally) is an
    // ancestor of the clip, not a row, and matching it here made
    // the count 2 after PRs #30/#31.
    final Iterable<Container> filled = tester
        .widgetList<Container>(find.descendant(
          of: find.byType(ClipRRect),
          matching: find.byType(Container),
        ))
        .where((Container c) =>
            c.decoration is BoxDecoration &&
            (c.decoration! as BoxDecoration).color != null);
    expect(filled, hasLength(1)); // the value bar only
    expect(
      (filled.single.decoration! as BoxDecoration).color,
      Colors.green,
    );

    await tester.tap(find.text('Hero'));
    expect(taps, 1);
    expect(events,
        <String>['component_tap:clickable_container:sidebar_exp_gained']);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Exp gained: 1. Hero, +10k')),
      matchesSemantics(
        label: 'Exp gained: 1. Hero, +10k',
        isButton: true,
        hasTapAction: true,
      ),
    );
  });

  testWidgets('hover visibly changes the shell fill',
      (WidgetTester tester) async {
    await tester.pumpWidget(_app(_preview(onTap: () {})));
    Color shellColor() => (tester
            .widget<AnimatedContainer>(find.byType(AnimatedContainer))
            .decoration! as BoxDecoration)
        .color!;
    final Color base = shellColor();
    expect(base, AppThemeTokens.light.previewFill);

    final TestGesture gesture =
        await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(find.text('Hero')));
    await tester.pumpAndSettle();

    expect(shellColor(), isNot(base));
    expect(shellColor(), AppThemeTokens.light.previewHoverFill);
    // Hover must be clearly distinguishable from the base fill, not
    // a barely-there tint (events preview, 2026-12-14).
    expect(
      (shellColor().computeLuminance() - base.computeLuminance()).abs(),
      greaterThan(0.02),
    );
  });

  testWidgets('every preview shares the same fill token',
      (WidgetTester tester) async {
    // Exp-gained-like and latest-events-like previews side by side:
    // identical shell fill, so events cannot render darker grey.
    await tester.pumpWidget(_app(Column(
      children: <Widget>[
        _preview(onTap: () {}),
        FeaturePreview(
          title: 'Latest events',
          onTap: () {},
          bodyHeight: 150,
          rows: const <FeaturePreviewRow>[
            FeaturePreviewRow(
              leading: Icon(Icons.trending_up, size: 13),
              title: 'Hero',
              secondary: 'Antica',
              valueText: '+1 · +82k exp',
            ),
          ],
        ),
      ],
    )));
    final List<Color?> fills = tester
        .widgetList<AnimatedContainer>(find.byType(AnimatedContainer))
        .map((AnimatedContainer c) => (c.decoration! as BoxDecoration).color)
        .toList();
    expect(fills, hasLength(2));
    expect(fills[0], AppThemeTokens.light.previewFill);
    expect(fills[1], fills[0]);
  });

  testWidgets('disabled body: no tap, footer stays reachable',
      (WidgetTester tester) async {
    int bodyTaps = 0;
    int footerTaps = 0;
    await tester.pumpWidget(_app(_preview(
      enabled: false,
      onTap: () => bodyTaps++,
      footer: TextButton(
        onPressed: () => footerTaps++,
        child: const Text('See all'),
      ),
    )));

    await tester.tap(find.text('Hero'));
    expect(bodyTaps, 0);
    await tester.tap(find.text('See all'));
    expect(footerTaps, 1);
  });

  testWidgets('state child replaces rows', (WidgetTester tester) async {
    await tester.pumpWidget(_app(_preview(
      onTap: () {},
      stateChild: const EmptyState(),
    )));
    expect(find.text('Waiting for data...'), findsOneWidget);
    expect(find.text('Hero'), findsNothing);
  });
}
