import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  final List<(String, Map<String, Object>)> events =
      <(String, Map<String, Object>)>[];

  setUp(() {
    events.clear();
    DsAnalytics.page = 'events';
    DsAnalytics.configure((String name, Map<String, Object> params) =>
        events.add((name, params)));
  });
  tearDown(() {
    DsAnalytics.configure(null);
    DsAnalytics.page = null;
  });

  testWidgets('PrimaryButton tap emits component_tap with text label',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PrimaryButton(text: 'Sign In!', onTap: () {}),
      ),
    ));
    await tester.tap(find.text('Sign In!'));
    expect(events, hasLength(1));
    expect(events.single.$1, 'component_tap');
    expect(events.single.$2, <String, Object>{
      'component': 'primary_button',
      'label': 'sign_in',
      'page': 'events',
    });
  });

  testWidgets('ClickableContainer silent without label, emits with label',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Column(children: <Widget>[
          ClickableContainer(onTap: () {}, child: const Text('silent')),
          ClickableContainer(
              analyticsLabel: 'event_card',
              onTap: () {},
              child: const Text('loud')),
        ]),
      ),
    ));
    await tester.tap(find.text('silent'));
    expect(events, isEmpty);
    await tester.tap(find.text('loud'));
    expect(events.single.$2['label'], 'event_card');
    expect(events.single.$2['component'], 'clickable_container');
  });

  test('no logger configured is a no-op; sanitize is snake_case', () {
    DsAnalytics.configure(null);
    DsAnalytics.log('tap', component: 'x', label: 'y');
    expect(DsAnalytics.sanitize('  Level Up / Down '), 'level_up_down');
  });
}
