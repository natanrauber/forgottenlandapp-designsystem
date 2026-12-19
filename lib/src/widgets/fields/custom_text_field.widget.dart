// Flutter imports:
import 'package:flutter/material.dart';
import '../others/feedback.dart';
import '../../tokens/tokens.dart';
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
  Widget build(BuildContext context) => SelectionContainer.disabled(child: SizedBox(height: AppSize.control, child: Stack(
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
      )));

  Color _color(BuildContext context) => enabled && !loading ? context.colors.textPrimary : context.colors.textSecondary;

  TextStyle _textStyle(BuildContext context) => TextStyle(
        fontSize: AppTypography.title,
        height: 1,
        color: _color(context),
      );

  InputDecoration _decoration(BuildContext context) => InputDecoration(
        constraints: const BoxConstraints(minHeight: AppSize.control),
        filled: true,
        labelText: label,
        labelStyle: TextStyle(color: context.colors.textSecondary, fontSize: AppTypography.title, height: 1),
        floatingLabelStyle: const TextStyle(
          fontSize: AppTypography.small,
          height: 1,
          color: AppColors.primary,
        ),
        prefixText: prefixText,
        prefixStyle: _textStyle(context),
      );

  Widget _loading(BuildContext context) => Container(
        margin: const EdgeInsets.only(right: AppSpacing.md),
        alignment: Alignment.centerRight,
        child: SizedBox(
          height: 14,
          width: 14,
          child: LoadingIndicator(color: context.colors.textSecondary, strokeWidth: 2),
        ),
      );
}
