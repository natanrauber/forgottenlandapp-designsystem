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

  testWidgets('CustomDropdown re-selecting current value emits no select',
      (WidgetTester tester) async {
    final List<String?> changes = <String?>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: CustomDropdown<String>(
          labelText: 'World',
          itemList: const <String>['Antica', 'Secura'],
          selectedItem: 'Antica',
          onChanged: changes.add,
        ),
      ),
    ));

    // Open the popup and re-select the already-selected value.
    await tester.tap(find.byType(CustomDropdown<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Antica').last);
    await tester.pumpAndSettle();
    expect(changes, <String?>['Antica']);
    expect(events, isEmpty);

    // Selecting a different value still emits component_select once.
    await tester.tap(find.byType(CustomDropdown<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Secura').last);
    await tester.pumpAndSettle();
    expect(changes, <String?>['Antica', 'Secura']);
    expect(events, hasLength(1));
    expect(events.single.$1, 'component_select');
    expect(events.single.$2['component'], 'dropdown');
    expect(events.single.$2['value'], 'secura');
  });
}
