import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/colors.dart';
import '../../tokens/tokens.dart';

/// One option of an [AppSegmentedControl].
class AppSegment<T> {
  const AppSegment({required this.value, required this.label, this.semanticLabel});

  final T value;
  final String label;
  final String? semanticLabel;
}

/// Button-like selector for mutually exclusive filters, recreated in
/// the master idiom (bgPaper track, yellow selected label) for the
/// no-redesign release line. Same API as the redesign component so
/// call sites match across branches. [isScrollable] keeps intrinsic
/// segment widths for longer sets (highscores/creatures categories)
/// and scrolls the selected segment into view; otherwise segments
/// share the width equally (events type).
class AppSegmentedControl<T> extends StatefulWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
    this.isScrollable = false,
    this.analyticsLabel,
    this.semanticLabel,
  });

  final List<AppSegment<T>> segments;
  final T selected;
  final ValueChanged<T>? onChanged;
  final bool enabled;
  final bool isScrollable;
  final String? analyticsLabel;
  final String? semanticLabel;

  @override
  State<AppSegmentedControl<T>> createState() => _AppSegmentedControlState<T>();
}

class _AppSegmentedControlState<T> extends State<AppSegmentedControl<T>> {
  List<GlobalKey> _keys = <GlobalKey>[];
  final ScrollController _scroll = ScrollController();
  bool _fadeLeft = false;
  bool _fadeRight = false;

  void _updateFade() {
    if (!_scroll.hasClients) return;
    final ScrollPosition pos = _scroll.position;
    final bool left = pos.pixels > 1;
    final bool right = pos.pixels < pos.maxScrollExtent - 1;
    if (left != _fadeLeft || right != _fadeRight) {
      setState(() {
        _fadeLeft = left;
        _fadeRight = right;
      });
    }
  }

  Widget _fade(bool left) => Positioned(
        left: left ? 0 : null,
        right: left ? null : 0,
        top: 0,
        bottom: 0,
        width: AppSpacing.xl,
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: left ? Alignment.centerLeft : Alignment.centerRight,
                end: left ? Alignment.centerRight : Alignment.centerLeft,
                colors: <Color>[
                  context.colors.bgDefault,
                  context.colors.bgDefault.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  bool get _interactive => widget.enabled && widget.onChanged != null;
  int get _selectedIndex => widget.segments.indexWhere((AppSegment<T> s) => s.value == widget.selected);

  @override
  void initState() {
    super.initState();
    _syncKeys();
    _scrollSelectedIntoView();
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateFade());
  }

  @override
  void didUpdateWidget(AppSegmentedControl<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.segments.length != widget.segments.length) _syncKeys();
    if (oldWidget.selected != widget.selected) _scrollSelectedIntoView();
  }

  void _syncKeys() => _keys = List<GlobalKey>.generate(widget.segments.length, (_) => GlobalKey());

  void _scrollSelectedIntoView() {
    if (!widget.isScrollable) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _selectedIndex < 0) return;
      final BuildContext? segment = _keys[_selectedIndex].currentContext;
      if (segment != null) {
        Scrollable.ensureVisible(segment, alignment: 0.5, duration: const Duration(milliseconds: 200));
      }
    });
  }

  void _select(int index) {
    if (!_interactive || widget.segments[index].value == widget.selected) return;
    if (widget.analyticsLabel != null) {
      DsAnalytics.componentSelect('segmented_control', widget.analyticsLabel!);
    }
    widget.onChanged!(widget.segments[index].value);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (!_interactive || event is KeyUpEvent) return KeyEventResult.ignored;
    final int current = _selectedIndex < 0 ? 0 : _selectedIndex;
    final int? next = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.arrowDown => (current + 1) % widget.segments.length,
      LogicalKeyboardKey.arrowLeft ||
      LogicalKeyboardKey.arrowUp =>
        (current - 1 + widget.segments.length) % widget.segments.length,
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => widget.segments.length - 1,
      _ => null,
    };
    if (next == null) return KeyEventResult.ignored;
    _select(next);
    return KeyEventResult.handled;
  }

  static const double _gap = 4;

  // Segments always fill the available width; scrollable sets only
  // scroll when labels cannot fit at that equal width.
  Widget _row(double available) {
    final int count = widget.segments.length;
    final double equal = available.isFinite ? (available - 4 - _gap * (count - 1)) / count : 0;
    double width(int i) {
      // Measure with the inherited style (MartianMono) and text scaler,
      // bold for the selected state, or labels get trimmed.
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: widget.segments[i].label,
          style: DefaultTextStyle.of(context).style.copyWith(fontSize: AppTypography.title, fontWeight: FontWeight.w700),
        ),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      return math.max(equal, math.max(72, painter.width + 32));
    }

    return Row(
      mainAxisSize: widget.isScrollable ? MainAxisSize.min : MainAxisSize.max,
      children: <Widget>[
        for (int i = 0; i < count; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: _gap),
          if (widget.isScrollable) SizedBox(width: width(i), child: _segment(i)) else Expanded(child: _segment(i)),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget track = Container(
      height: AppSize.control,
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xxs),
      decoration: BoxDecoration(
        color: context.colors.bgDefault,
        border: Border.all(
            color: context.colors.textSecondary.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(AppRadius.panel),
      ),
      child: LayoutBuilder(
        builder: (_, BoxConstraints constraints) => widget.isScrollable
            ? NotificationListener<ScrollNotification>(
                onNotification: (_) {
                  _updateFade();
                  return false;
                },
                child: Stack(children: <Widget>[
                  SingleChildScrollView(
                    controller: _scroll,
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: _row(constraints.maxWidth),
                  ),
                  if (_fadeLeft) _fade(true),
                  if (_fadeRight) _fade(false),
                ]),
              )
            : _row(constraints.maxWidth),
      ),
    );
    final Widget control = SelectionContainer.disabled(child: Focus(
      canRequestFocus: false,
      onKeyEvent: _handleKey,
      child: Opacity(opacity: _interactive ? 1 : 0.5, child: track),
    ));
    if (widget.semanticLabel == null) return control;
    return Semantics(container: true, label: widget.semanticLabel, child: control);
  }

  Widget _segment(int index) {
    final AppSegment<T> segment = widget.segments[index];
    final bool selected = segment.value == widget.selected;
    return Semantics(
      key: _keys[index],
      container: true,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      enabled: _interactive,
      label: segment.semanticLabel ?? segment.label,
      onTap: _interactive ? () => _select(index) : null,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _interactive ? () => _select(index) : null,
            borderRadius: BorderRadius.circular(AppRadius.panel),
            hoverColor: context.colors.bgHover,
            splashColor: context.colors.bgHover,
            highlightColor: Colors.transparent,
            mouseCursor: _interactive ? SystemMouseCursors.click : MouseCursor.defer,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              constraints: BoxConstraints(minHeight: AppSize.control - AppSpacing.xxs * 2 - 2, minWidth: widget.isScrollable ? 72 : 0),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              decoration: BoxDecoration(
                color: selected ? context.colors.bgHover : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.row),
              ),
              alignment: Alignment.center,
              child: Text(
                segment.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: AppTypography.title,
                  height: 1,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                  color: selected ? AppColors.primary : context.colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
