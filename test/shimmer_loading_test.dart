// The ancestor Shimmer is mounted permanently, so its animation
// controller must repeat only while a descendant ShimmerLoading is
// actually loading -- never ticking forever behind static content.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  Widget app({required bool isLoading}) => MaterialApp(
        home: Scaffold(
          body: Shimmer(
            child: ShimmerLoading(
              isLoading: isLoading,
              child: const SizedBox(width: 100, height: 20),
            ),
          ),
        ),
      );

  testWidgets('controller idles when nothing is loading',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(isLoading: false));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse,
        reason: 'no repeating animation behind static content');
  });

  testWidgets('controller runs while loading and stops after',
      (WidgetTester tester) async {
    await tester.pumpWidget(app(isLoading: true));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.hasScheduledFrame, isTrue,
        reason: 'shimmer sweeping while loading');

    await tester.pumpWidget(app(isLoading: false));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse,
        reason: 'stops once loading ends');
  });
}
