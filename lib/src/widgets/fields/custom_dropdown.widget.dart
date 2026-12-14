// ignore_for_file: avoid_positional_boolean_parameters

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/tokens.dart';
import '../../utils/dismiss_keyboard.dart';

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
    this.analyticsLabel,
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

  /// Distinguishes this instance in `component_select` events.
  /// Defaults to [labelText]. The selected value is sent sanitized;
  /// only use for non-personal option sets (worlds, categories, types).
  final String? analyticsLabel;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  final FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: widget.enabled && !widget.loading
            ? SystemMouseCursors.click
            : MouseCursor.defer,
        child: GestureDetector(
          onTap: () => dismissKeyboard(context),
          child: Stack(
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
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: child,
                  ),
                  dialogProps: DialogProps(
                    backgroundColor: context.colors.bgDefault,
                  ),
                  searchFieldProps: _searchFieldProps,
                  emptyBuilder: _emptyBuilder,
                ),
                onChanged: (T? value) {
                  final String? label =
                      widget.analyticsLabel ?? widget.labelText;
                  // Re-selecting the current value is not a change, so
                  // it must not emit component_select. The onChanged
                  // callback below still fires either way, preserving
                  // the existing consumer contract.
                  if (label != null && value != widget.selectedItem) {
                    DsAnalytics.log('select',
                        component: 'dropdown',
                        label: label,
                        extra: <String, Object>{
                          'value': DsAnalytics.sanitize(
                              widget.itemAsString?.call(value) ?? '$value'),
                        });
                  }
                  widget.onChanged?.call(value);
                },
                onSaved: widget.onSaved,
                validator: widget.validator,
                autoValidateMode: AutovalidateMode.onUserInteraction,
              ),

              IgnorePointer(
                child: Padding(
                  padding: const EdgeInsets.only(left: 12, top: 15, right: 32),
                  child: Text(
                    (widget.selectedItem ?? '').toString(),
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      height: 16 / 14,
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
          ),
        ),
      );

  InputDecoration get _dropdownSearchDecoration => InputDecoration(
        filled: true,
        labelText: widget.labelText,
        labelStyle: TextStyle(
          color: context.colors.primary,
        ),
        floatingLabelStyle: TextStyle(
          fontSize: 14,
          height: 1,
          color: widget.enabled
              ? context.colors.primary
              : context.colors.textSecondary.withValues(alpha: 0.5),
        ),
      );

  DropdownButtonProps get _dropdownButtonProps => DropdownButtonProps(
        focusNode: focusNode,
        icon: widget.enabled && widget.loading
            ? _loading()
            : Icon(
                CupertinoIcons.chevron_down,
                size: 17,
                color: !widget.enabled
                    ? Colors.transparent
                    : widget.loading
                        ? context.colors.textSecondary
                        : context.colors.primary,
              ),
      );

  Widget _loading() => SizedBox(
        height: 14,
        width: 14,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: context.colors.textSecondary,
        ),
      );

  SizedBox _dropdownBuilder(BuildContext context, T? value) => SizedBox(
        height: 16,
        child: Text(
          (value ?? '').toString(),
          style: const TextStyle(
            fontSize: 14,
            height: 16 / 14,
            color: Colors.transparent,
          ),
        ),
      );

  Widget Function(BuildContext context, T? value, bool enabled)
      get _popupItemBuilder =>
          widget.popupItemBuilder ??
          (BuildContext context, T? value, bool enabled) => Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 25,
                ),
                child: Text(
                  value.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    color: value == widget.selectedItem
                        ? context.colors.primary
                        : context.colors.textPrimary,
                  ),
                ),
              );

  TextFieldProps get _searchFieldProps => TextFieldProps(
        cursorColor: context.colors.primary,
        padding: const EdgeInsets.all(12),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: context.colors.textPrimary,
            ),
        decoration: InputDecoration(
          filled: true,
          fillColor: context.colors.bgPaper,
          hintText: 'Search',
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: context.colors.textSecondary.withValues(alpha: 0.5),
              ),
        ),
      );

  Padding Function(BuildContext context, String? searchEntry)
      get _emptyBuilder => (BuildContext context, String? searchEntry) =>
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
            child: Text(
              'No data found',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary.withValues(alpha: 0.5),
                  ),
            ),
          );

  bool _filter(T? element, String? filter) {
    if (filter == null || filter == '') return true;

    /// string
    if (element is String &&
        element.toLowerCase().contains(filter.toLowerCase())) {
      return true;
    } else if (element
        .toString()
        .toLowerCase()
        .contains(filter.toLowerCase())) {
      return true;
    }

    return false;
  }
}
