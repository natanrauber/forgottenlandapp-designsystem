// ignore_for_file: avoid_positional_boolean_parameters

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../designsystem.dart';

class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    this.enabled = true,
    required this.labelText,
    required this.itemList,
    this.selectedItem,
    this.filter,
    this.itemAsString,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.popupItemBuilder,
    this.loading = false,
  });

  final bool enabled;
  final String? labelText;
  final List<T>? itemList;
  final T? selectedItem;
  final bool Function(T? element, String? filter)? filter;
  final void Function(T? value)? onChanged;
  final void Function(T? value)? onSaved;
  final String? Function(T? value)? validator;
  final String Function(T?)? itemAsString;
  final Widget Function(BuildContext, T?, bool)? popupItemBuilder;
  final bool loading;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  final FocusNode focusNode = FocusNode();
  bool _hover = false;

  @override
  Widget build(BuildContext context) => SelectionContainer.disabled(child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        cursor: widget.enabled && !widget.loading ? SystemMouseCursors.click : MouseCursor.defer,
        child: GestureDetector(
          onTap: () => dismissKeyboard(context),
          child: SizedBox(height: AppSize.control, child: Stack(
            children: <Widget>[
              //
              DropdownSearch<T>(
                enabled: widget.enabled && !widget.loading,
                filterFn: widget.filter ?? _filter,
                itemAsString: widget.itemAsString,
                selectedItem: widget.selectedItem,
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: _dropdownSearchDecoration,
                ),
                dropdownButtonProps: _dropdownButtonProps,
                items: widget.itemList ?? <T>[],
                dropdownBuilder: _dropdownBuilder,
                popupProps: PopupProps<T>.dialog(
                  showSearchBox: true,
                  searchDelay: Duration.zero,
                  itemBuilder: _popupItemBuilder,
                  containerBuilder: (_, Widget child) => Container(
                    decoration: BoxDecoration(
                      color: context.colors.bgDefault,
                      borderRadius: BorderRadius.circular(AppRadius.panel),
                    ),
                    child: child,
                  ),
                  dialogProps: DialogProps(
                    backgroundColor: context.colors.bgDefault,
                  ),
                  searchFieldProps: _searchFieldProps,
                  emptyBuilder: _emptyBuilder,
                ),
                onChanged: widget.onChanged,
                onSaved: widget.onSaved,
                validator: widget.validator,
                autoValidateMode: AutovalidateMode.onUserInteraction,
              ),

              IgnorePointer(
                child: Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.md, top: 15, right: AppSpacing.xxxl),
                  child: Text(
                    (widget.selectedItem ?? '').toString(),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppTypography.title,
                      height: 1,
                      color: !widget.enabled
                          ? context.colors.textSecondary.withValues(alpha: 0.5)
                          : widget.loading
                              ? context.colors.textSecondary
                              : context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          )),
        ),
      ));

  InputDecoration get _dropdownSearchDecoration => InputDecoration(
        constraints: const BoxConstraints(minHeight: AppSize.control),
        filled: true,
        fillColor: _hover && widget.enabled && !widget.loading ? context.colors.bgHover : context.colors.bgDefault,
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.panel)),
          borderSide: BorderSide(
              color: context.colors.textSecondary
                  .withValues(alpha: _hover && widget.enabled ? 0.8 : 0.5)),
        ),
        labelText: widget.labelText,
        labelStyle: TextStyle(
          fontSize: AppTypography.title,
          height: 1,
          color: context.colors.textSecondary,
        ),
        floatingLabelStyle: TextStyle(
          fontSize: AppTypography.small,
          height: 1,
          color: widget.enabled ? AppColors.primary : context.colors.textSecondary.withValues(alpha: 0.5),
        ),
      );

  DropdownButtonProps get _dropdownButtonProps => DropdownButtonProps(
        focusNode: focusNode,
        icon: widget.enabled && widget.loading
            ? _loading()
            : Icon(
                CupertinoIcons.chevron_down,
                size: AppIconSize.lg,
                color: !widget.enabled
                    ? Colors.transparent
                    : widget.loading
                        ? context.colors.textSecondary
                        : AppColors.primary,
              ),
      );

  Widget _loading() => SizedBox(
        height: 14,
        width: 14,
        child: LoadingIndicator(color: context.colors.textSecondary, strokeWidth: 2),
      );

  SizedBox _dropdownBuilder(BuildContext context, T? value) => SizedBox(
        height: 16,
        child: Text(
          (value ?? '').toString(),
          style: const TextStyle(color: Colors.transparent),
        ),
      );

  Widget Function(BuildContext context, T? value, bool enabled) get _popupItemBuilder =>
      widget.popupItemBuilder ??
      (BuildContext context, T? value, bool enabled) => Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 25,
            ),
            child: Text(
              value.toString(),
              style: TextStyle(
                fontSize: AppTypography.title,
                height: 1,
                color: value == widget.selectedItem ? AppColors.primary : context.colors.textPrimary,
              ),
            ),
          );

  TextFieldProps get _searchFieldProps => TextFieldProps(
        cursorColor: AppColors.white,
        padding: const EdgeInsets.all(AppSpacing.md),
        style: appTheme().textTheme.bodyMedium?.copyWith(
              color: context.colors.textPrimary,
            ),
        decoration: InputDecoration(
          filled: true,
          fillColor: context.colors.bgPaper,
          hintText: 'Search',
          hintStyle: appTheme().textTheme.bodyMedium?.copyWith(
                color: context.colors.textSecondary.withValues(alpha: 0.5),
              ),
        ),
      );

  Padding Function(BuildContext context, String? searchEntry) get _emptyBuilder =>
      (BuildContext context, String? searchEntry) => Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.compact, horizontal: 25),
            child: Text(
              'No data found',
              style: appTheme().textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary.withValues(alpha: 0.5),
                  ),
            ),
          );

  bool _filter(T? element, String? filter) {
    if (filter == null || filter == '') return true;

    /// string
    if (element is String && element.toLowerCase().contains(filter.toLowerCase())) {
      return true;
    } else if (element.toString().toLowerCase().contains(filter.toLowerCase())) {
      return true;
    }

    return false;
  }
}
