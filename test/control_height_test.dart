import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  testWidgets('controls share AppSize.control height', (WidgetTester tester) async {
    final TextEditingController controller = TextEditingController();
    await tester.pumpWidget(MaterialApp(
      theme: appTheme(),
      home: Scaffold(
        body: Column(children: <Widget>[
          PrimaryButton(text: 'Search', onTap: () {}),
          SecondaryButton(text: 'Clear', onTap: () {}),
          CustomTextField(label: 'Search character…', controller: controller),
          CustomDropdown<String>(
            labelText: 'World',
            itemList: const <String>['All worlds'],
            selectedItem: 'All worlds',
            onChanged: (String? _) {},
          ),
          AppSegmentedControl<String>(
            segments: const <AppSegment<String>>[AppSegment<String>(value: 'All', label: 'All')],
            selected: 'All',
            onChanged: (String? _) {},
          ),
        ]),
      ),
    ));
    for (final Type type in <Type>[
      PrimaryButton,
      SecondaryButton,
      CustomTextField,
      CustomDropdown<String>,
      AppSegmentedControl<String>,
    ]) {
      expect(tester.getSize(find.byType(type)).height, AppSize.control, reason: '$type');
    }
  });
}
