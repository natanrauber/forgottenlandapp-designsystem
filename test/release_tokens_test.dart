import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

void main() {
  test('master palette is unchanged', () {
    expect(AppColors.primary, const Color(0xFFFFD54F));
    expect(AppColors.blue, const Color(0xFF4285F4));
    expect(AppColors.green, const Color(0xFF3CC13B));
    expect(AppColors.red, const Color(0xFFDB4437));
    expect(AppColors.yellow, const Color(0xFFF4B400));
    expect(AppColors.bgDefault, const Color(0xFF181819));
    expect(AppColors.bgPaper, const Color(0xFF212122));
  });

  test('event styles use master colors', () {
    expect(EventStyle.of('advancement').color, AppColors.green);
    expect(EventStyle.of('regression').color, AppColors.red);
    expect(EventStyle.of('death').color, AppColors.red);
  });

  test('tokens name master values', () {
    expect(AppRadius.card, 8);
    expect(AppRadius.panel, 6);
    expect(AppRadius.row, 5);
    expect(appTheme().scaffoldBackgroundColor, AppColors.bgDefault);
  });
}
