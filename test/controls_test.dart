import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  tearDown(() => DsAnalytics.configure(null));

  test('filter field width matches the legacy duplicated formula', () {
    // Events/highscores/online: 16px padding.
    expect(FilterBarMetrics.fieldWidth(400), (400 - 42) / 2);
    expect(FilterBarMetrics.fieldWidth(500), (500 - 52) / 3);
    expect(FilterBarMetrics.fieldWidth(700), (700 - 62) / 4);
    expect(FilterBarMetrics.fieldWidth(1200), (800 - 62) / 4);
    // Bazaar: 20px padding, some fields 1.5x.
    expect(
      FilterBarMetrics.fieldWidth(400, horizontalPadding: 20),
      (400 - 50) / 2,
    );
    expect(
      FilterBarMetrics.fieldWidth(700, horizontalPadding: 20, scale: 1.5),
      1.5 * (700 - 70) / 4,
    );
    expect(
      FilterBarMetrics.fieldWidth(1200, horizontalPadding: 20, scale: 1.5),
      1.5 * (800 - 70) / 4,
    );
  });

  testWidgets('segmented control selects, logs, and reads as radio group',
      (WidgetTester tester) async {
    final List<String> events = <String>[];
    DsAnalytics.configure(
      (String name, Map<String, Object> parameters) => events.add(
        '$name:${parameters['component']}:${parameters['label']}'
        ':${parameters['value']}',
      ),
    );
    String selected = 'all';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) =>
                AppSegmentedControl<String>(
              semanticLabel: 'Event type',
              analyticsLabel: 'events_type',
              selected: selected,
              onChanged: (String value) => setState(() => selected = value),
              segments: const <AppSegment<String>>[
                AppSegment<String>(value: 'all', label: 'All'),
                AppSegment<String>(value: 'advancement', label: 'Level up'),
                AppSegment<String>(value: 'regression', label: 'Level down'),
                AppSegment<String>(value: 'death', label: 'Death'),
              ],
            ),
          ),
        ),
      ),
    );

    // 44pt touch targets.
    expect(tester.getSize(find.text('Death')).height, lessThanOrEqualTo(44));
    expect(
      tester.getSize(find.bySemanticsLabel('Death')).height,
      greaterThanOrEqualTo(44),
    );

    await tester.tap(find.text('Death'));
    await tester.pumpAndSettle();
    expect(selected, 'death');
    expect(events, <String>[
      'component_select:segmented_control:events_type:death',
    ]);

    // Radio semantics: selected segment checked, others not.
    expect(
      tester.getSemantics(find.bySemanticsLabel('Death')),
      matchesSemantics(
        label: 'Death',
        isChecked: true,
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
        isEnabled: true,
        hasEnabledState: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('All')),
      matchesSemantics(
        label: 'All',
        isChecked: false,
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
        isEnabled: true,
        hasEnabledState: true,
      ),
    );

    // Re-selecting the current segment is a silent no-op.
    await tester.tap(find.text('Death'));
    await tester.pumpAndSettle();
    expect(events.length, 1);
  });

  testWidgets('segmented control arrow keys move selection and focus',
      (WidgetTester tester) async {
    String selected = 'all';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) =>
                AppSegmentedControl<String>(
              selected: selected,
              onChanged: (String value) => setState(() => selected = value),
              segments: const <AppSegment<String>>[
                AppSegment<String>(value: 'all', label: 'All'),
                AppSegment<String>(value: 'advancement', label: 'Level up'),
                AppSegment<String>(value: 'death', label: 'Death'),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(selected, 'advancement');
    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pumpAndSettle();
    expect(selected, 'death');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(selected, 'all');
  });

  testWidgets('sheet on narrow, dialog on wide, both solid themed bgPaper',
      (WidgetTester tester) async {
    Future<void> pumpAt(Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) => TextButton(
                onPressed: () => showAppSheet(
                  context,
                  title: 'About events',
                  analyticsLabel: 'events_info',
                  child: const Text('Sheet body'),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
    }

    final List<String> events = <String>[];
    DsAnalytics.configure(
      (String name, Map<String, Object> parameters) =>
          events.add('$name:${parameters['component']}:${parameters['label']}'),
    );

    await pumpAt(const Size(400, 800));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('Sheet body'), findsOneWidget);
    final BottomSheet sheet =
        tester.widget<BottomSheet>(find.byType(BottomSheet));
    expect(sheet.backgroundColor, AppThemeTokens.light.bgPaper);
    expect(events, <String>['component_tap:app_sheet:events_info']);

    // Esc closes the sheet.
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);

    await pumpAt(const Size(1000, 800));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    final AlertDialog dialog =
        tester.widget<AlertDialog>(find.byType(AlertDialog));
    expect(dialog.backgroundColor, AppThemeTokens.light.bgPaper);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('filter bar renders header, fields, trailing and below',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FilterBar(
            header: Text('segmented'),
            fields: <Widget>[Text('world'), Text('type')],
            trailing: Text('info'),
            below: <Widget>[Text('search')],
          ),
        ),
      ),
    );
    expect(find.text('segmented'), findsOneWidget);
    expect(find.text('world'), findsOneWidget);
    expect(find.text('info'), findsOneWidget);
    expect(find.text('search'), findsOneWidget);
  });
}
