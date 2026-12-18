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
  Widget build(BuildContext context) => Stack(
        alignment: Alignment.centerRight,
        children: <Widget>[
          //
          Focus(
            child: TextFormField(
              enabled: enabled && !loading,
              controller: controller,
              obscureText: obscureText,
              decoration: _decoration(context),
              keyboardType: keyboardType,
              style: _textStyle(context),
              inputFormatters: formatters,
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              onChanged: onChanged,
              onSaved: onSaved,
              onEditingComplete: onEditingComplete,
            ),
          ),

          if (suffixIcon != null && !loading) suffixIcon!,

          if (loading) _loading(context),
        ],
      );

  Color _color(BuildContext context) => enabled && !loading ? context.colors.textPrimary : context.colors.textSecondary;

  TextStyle _textStyle(BuildContext context) => TextStyle(
        fontSize: 11,
        height: 1,
        color: _color(context),
      );

  InputDecoration _decoration(BuildContext context) => InputDecoration(
        filled: true,
        labelText: label,
        labelStyle: TextStyle(color: context.colors.textSecondary, fontSize: 11, height: 1),
        floatingLabelStyle: const TextStyle(
          fontSize: 11,
          height: 1,
          color: AppColors.primary,
        ),
        prefixText: prefixText,
        prefixStyle: _textStyle(context),
      );

  Widget _loading(BuildContext context) => Container(
        margin: const EdgeInsets.only(right: 12),
        alignment: Alignment.centerRight,
        child: SizedBox(
          height: 14,
          width: 14,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: context.colors.textSecondary,
          ),
        ),
      );
}
