// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/colors.dart';

/// [custom types]
typedef Keyboard = TextInputType?;
typedef Formatters = List<TextInputFormatter>?;
typedef Validator = String? Function(String?)?;
typedef OnChanged = void Function(String?)?;
typedef OnSaved = void Function(String?)?;
typedef TextController = TextEditingController;

/// [CustomTextField]
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    this.enabled = true,
    required this.label,
    required this.controller,
    this.prefixText,
    this.keyboardType = TextInputType.text,
    this.formatters,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onEditingComplete,
    this.obscureText = false,
    this.suffixIcon,
    this.loading = false,
  });

  final bool enabled;
  final String label;
  final TextController controller;
  final String? prefixText;
  final Keyboard keyboardType;
  final Formatters formatters;
  final Validator validator;
  final OnChanged onChanged;
  final OnSaved onSaved;
  final void Function()? onEditingComplete;
  final bool obscureText;
  final Widget? suffixIcon;
  final bool loading;

  @override
  Widget build(BuildContext context) => Focus(
        child: TextFormField(
          enabled: enabled && !loading,
          controller: controller,
          obscureText: obscureText,
          decoration: _decoration,
          keyboardType: keyboardType,
          style: _textStyle,
          inputFormatters: formatters,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: onChanged,
          onSaved: onSaved,
          onEditingComplete: onEditingComplete,
        ),
      );

  Color get _color => enabled && !loading ? AppColors.textPrimary : AppColors.textSecondary;

  TextStyle get _textStyle => TextStyle(
        fontSize: 14,
        height: 1,
        color: _color,
      );

  InputDecoration get _decoration => InputDecoration(
        filled: true,
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        floatingLabelStyle: const TextStyle(
          fontSize: 14,
          height: 1,
          color: AppColors.primary,
        ),
        prefixText: prefixText,
        prefixStyle: _textStyle,
        // Native suffixIcon reserves horizontal space in the decoration,
        // so typed text stops before the icon instead of running under it.
        suffixIcon: loading ? _loading() : suffixIcon,
      );

  Widget _loading() => const Padding(
        padding: EdgeInsets.only(right: 12),
        child: SizedBox(
          height: 14,
          width: 14,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.textSecondary,
          ),
        ),
      );
}
