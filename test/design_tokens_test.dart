import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  test('tokens preserve current literal values', () {
    expect(AppSpacing.md, 12);
    expect(AppRadius.sm, 5);
    expect(AppRadius.md, 8);
    expect(AppBreakpoints.medium, 800);
    expect(AppTypography.body, 13);
    expect(AppThemeTokens.dark.bgDefault, AppColors.bgDefault);
    expect(AppThemeTokens.dark.bgPaper, AppColors.bgPaper);
    expect(
      AppThemeTokens.forBrightness(Brightness.light).brightness,
      Brightness.light,
    );
  });

  testWidgets('state components render', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: <Widget>[
              LoadingIndicator(),
              EmptyState(),
              SectionHeader(title: 'Latest events'),
              LiveDot(animated: false),
            ],
          ),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Waiting for data...'), findsOneWidget);
    expect(find.text('Latest events'), findsOneWidget);
  });
}
