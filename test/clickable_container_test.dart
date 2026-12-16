import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  testWidgets(
      'focus/splash ink paints above the opaque fill, layout preserved',
      (WidgetTester tester) async {
    int taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ClickableContainer(
            onTap: () => taps++,
            height: 80,
            width: 160,
            padding: const EdgeInsets.all(12),
            alignment: Alignment.center,
            color: Colors.red,
            hoverColor: Colors.blue,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.iosCard),
              border: Border.all(color: Colors.black),
            ),
            child: const Text('Tap'),
          ),
        ),
      ),
    );

    // The InkWell (and its transparent Material) must live inside
    // the filled shell: ink features paint on the Material below
    // the InkWell's child, so an InkWell outside the shell leaves
    // the focus tint and splash hidden under the opaque fill.
    expect(
      find.descendant(
        of: find.byType(AnimatedContainer),
        matching: find.byType(InkWell),
      ),
      findsOneWidget,
    );
    final InkWell inkWell = tester.widget<InkWell>(find.byType(InkWell));
    expect(inkWell.focusColor, isNotNull);
    expect(inkWell.focusColor, isNot(Colors.transparent));
    expect(inkWell.splashColor, isNotNull);
    expect(inkWell.splashColor, isNot(Colors.transparent));
    expect(inkWell.highlightColor, Colors.transparent);
    expect(
      inkWell.borderRadius,
      BorderRadius.circular(AppRadius.iosCard),
    );

    // Fill stays on the shell, outline in its foreground.
    final AnimatedContainer shell =
        tester.widget<AnimatedContainer>(find.byType(AnimatedContainer));
    expect((shell.decoration! as BoxDecoration).color, Colors.red);
    expect((shell.decoration! as BoxDecoration).border, isNull);
    expect(
      (shell.foregroundDecoration! as BoxDecoration).border,
      isNotNull,
    );

    // Padding + alignment still center the child in the surface.
    expect(
      tester.getCenter(find.text('Tap')),
      tester.getCenter(find.byType(ClickableContainer)),
    );
    expect(
      tester.getSize(find.byType(ClickableContainer)),
      const Size(160, 80),
    );

    await tester.tap(find.text('Tap'));
    expect(taps, 1);
  });
}
