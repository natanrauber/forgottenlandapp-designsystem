import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/tokens.dart';

/// One option of an [AppSegmentedControl].
class AppSegment<T> {
  const AppSegment({
    required this.value,
    required this.label,
    this.icon,
    this.semanticLabel,
  });

  final T value;

  /// Visible segment text. Keep it short; long option sets belong in a
  /// dropdown (worlds) or a scrollable segmented control (categories).
  final String label;

  final IconData? icon;

  /// Screen-reader label when [label] alone is ambiguous in context
  /// (e.g. "Level up events" instead of "Level up").
  final String? semanticLabel;
}

/// iOS-style segmented control (Phase D, 2026-12-13): a solid
/// segmentedTrack token track with a solid
/// segmentedThumb token pill under the selected segment. Surfaces
/// stay opaque — no translucent/blurred effect (decided 2026-12-13).
///
/// Use it for mutually exclusive filters with few, short options
/// (events type: All/Level up/Level down/Death). With [isScrollable]
/// the segments keep their intrinsic width and scroll horizontally,
/// for longer option sets that still read as one switch (highscores
/// and creatures categories); the selected segment scrolls into view.
///
/// Semantics: each segment is a radio in a mutually exclusive group
/// (`checked` + `inMutuallyExclusiveGroup`), so screen readers announce
/// "selected, radio button, 2 of 4"-style state. Keyboard: Tab reaches
/// the segments, Enter/Space selects, Left/Right arrows move the
/// selection (and focus) like a native radio group, Home/End jump to
/// the ends. Every segment is a 44pt touch target.
///
/// Analytics: selecting emits `component_select` with component
/// `segmented_control`, the client-set [analyticsLabel] and the
/// sanitized selected value, matching the dropdown. Re-selecting
/// the current segment is a no-op and emits nothing.
class AppSegmentedControl<T> extends StatefulWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
    this.isScrollable = false,
    this.minSegmentWidth = 72,
    this.analyticsLabel,
    this.semanticLabel,
  });

  final List<AppSegment<T>> segments;
  final T selected;

  /// Called with the newly selected value. Null disables the control.
  final ValueChanged<T>? onChanged;

  final bool enabled;

  /// Intrinsic-width segments in a horizontal scroll view instead of
  /// equal-width segments filling the available width.
  final bool isScrollable;

  /// Minimum segment width when [isScrollable].
  final double minSegmentWidth;

  /// Client-set analytics label (snake_case, no personal data);
  /// null = silent selection.
  final String? analyticsLabel;

  /// Name of the whole group for screen readers (e.g. "Event type").
  final String? semanticLabel;

  @override
  State<AppSegmentedControl<T>> createState() => _AppSegmentedControlState<T>();
}

class _AppSegmentedControlState<T> extends State<AppSegmentedControl<T>> {
  List<FocusNode> _focusNodes = <FocusNode>[];
  List<GlobalKey> _segmentKeys = <GlobalKey>[];

  bool get _interactive => widget.enabled && widget.onChanged != null;

  int get _selectedIndex => widget.segments
      .indexWhere((AppSegment<T> s) => s.value == widget.selected);

  @override
  void initState() {
    super.initState();
    _syncNodes();
    _scrollSelectedIntoView();
  }

  @override
  void didUpdateWidget(AppSegmentedControl<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.segments.length != widget.segments.length) _syncNodes();
    if (oldWidget.selected != widget.selected) _scrollSelectedIntoView();
  }

  @override
  void dispose() {
    for (final FocusNode node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _syncNodes() {
    for (final FocusNode node in _focusNodes) {
      node.dispose();
    }
    _focusNodes = List<FocusNode>.generate(
      widget.segments.length,
      (int i) => FocusNode(debugLabel: 'segmented-$i'),
    );
    _segmentKeys = List<GlobalKey>.generate(
      widget.segments.length,
      (int i) => GlobalKey(),
    );
  }

  /// In scrollable mode the selected segment can start off-screen
  /// (e.g. "Rook Master" at the end of the category list); bring it
  /// into view without stealing focus.
  void _scrollSelectedIntoView() {
    if (!widget.isScrollable) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final int index = _selectedIndex;
      if (index < 0 || index >= _segmentKeys.length) return;
      final BuildContext? segmentContext = _segmentKeys[index].currentContext;
      if (segmentContext == null) return;
      Scrollable.ensureVisible(
        segmentContext,
        alignment: 0.5,
        duration:
            AppMotion.durationFor(context, const Duration(milliseconds: 200)),
        curve: Curves.easeOut,
      );
    });
  }

  void _select(int index, {bool moveFocus = false}) {
    if (!_interactive || index < 0 || index >= widget.segments.length) return;
    if (moveFocus) _focusNodes[index].requestFocus();
    final AppSegment<T> segment = widget.segments[index];
    if (segment.value == widget.selected) return;
    if (widget.analyticsLabel != null) {
      DsAnalytics.log(
        'select',
        component: 'segmented_control',
        label: widget.analyticsLabel!,
        extra: <String, Object>{
          'value': DsAnalytics.sanitize('${segment.value}'),
        },
      );
    }
    widget.onChanged!(segment.value);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (!_interactive || event is KeyUpEvent) return KeyEventResult.ignored;
    final int focused = _focusNodes.indexWhere((FocusNode n) => n.hasFocus);
    final int current = focused >= 0 ? focused : _selectedIndex;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowRight:
      case LogicalKeyboardKey.arrowDown:
        _select((current + 1) % widget.segments.length, moveFocus: true);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowLeft:
      case LogicalKeyboardKey.arrowUp:
        _select(
          (current - 1 + widget.segments.length) % widget.segments.length,
          moveFocus: true,
        );
        return KeyEventResult.handled;
      case LogicalKeyboardKey.home:
        _select(0, moveFocus: true);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.end:
        _select(widget.segments.length - 1, moveFocus: true);
        return KeyEventResult.handled;
      default:
        return KeyEventResult.ignored;
    }
  }

  static const double _gap = 4;

  // Segments always fill the available width; scrollable sets only
  // scroll when labels cannot fit at that equal width.
  Widget _row(BuildContext context, double available) {
    final int count = widget.segments.length;
    final double equal =
        available.isFinite ? (available - 4 - _gap * (count - 1)) / count : 0;
    double width(int i) {
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: widget.segments[i].label,
          style: const TextStyle(
              fontSize: AppTypography.body, fontWeight: FontWeight.w600),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final double icon = widget.segments[i].icon == null ? 0 : 28;
      return math.max(
          equal, math.max(widget.minSegmentWidth, painter.width + 28 + icon));
    }

    return Row(
      mainAxisSize: widget.isScrollable ? MainAxisSize.min : MainAxisSize.max,
      children: <Widget>[
        for (int i = 0; i < count; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: _gap),
          if (widget.isScrollable)
            SizedBox(width: width(i), child: _segment(context, i))
          else
            Expanded(child: _segment(context, i)),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget track = Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: context.colors.segmentedTrack,
        borderRadius: BorderRadius.circular(AppRadius.iosGrouped),
        border: Border.all(color: context.colors.separator),
      ),
      child: LayoutBuilder(
        builder: (_, BoxConstraints constraints) => widget.isScrollable
            ? SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: _row(context, constraints.maxWidth),
              )
            : _row(context, constraints.maxWidth),
      ),
    );

    final Widget control = Focus(
      canRequestFocus: false,
      onKeyEvent: _handleKey,
      child: Opacity(opacity: _interactive ? 1 : 0.5, child: track),
    );

    if (widget.semanticLabel == null) return control;
    return Semantics(
      container: true,
      label: widget.semanticLabel,
      child: control,
    );
  }

  Widget _segment(BuildContext context, int index) {
    final AppSegment<T> segment = widget.segments[index];
    final bool selected = segment.value == widget.selected;
    final Duration duration =
        AppMotion.durationFor(context, const Duration(milliseconds: 200));

    final Widget content = AnimatedContainer(
      duration: duration,
      curve: Curves.easeOut,
      constraints: BoxConstraints(
        minHeight: 44,
        minWidth: widget.isScrollable ? widget.minSegmentWidth : 0,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: selected ? context.colors.segmentedThumb : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (segment.icon != null) ...<Widget>[
            Icon(
              segment.icon,
              size: AppIconSize.md,
              color: selected
                  ? context.colors.textPrimary
                  : context.colors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.legacy6),
          ],
          Flexible(
            child: Text(
              segment.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppTypography.body,
                // Selected reads by weight + pill, not color alone.
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected
                    ? context.colors.textPrimary
                    : context.colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );

    return Semantics(
      key: _segmentKeys[index],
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
            focusNode: _focusNodes[index],
            onTap: _interactive ? () => _select(index) : null,
            borderRadius: BorderRadius.circular(AppRadius.md),
            hoverColor: context.colors.bgHover,
            // Visible keyboard focus, distinct from hover (Phase E).
            focusColor: context.colors.focusRing.withValues(alpha: 0.18),
            splashColor: context.colors.bgHover,
            highlightColor: Colors.transparent,
            mouseCursor:
                _interactive ? SystemMouseCursors.click : MouseCursor.defer,
            child: content,
          ),
        ),
      ),
    );
  }
}
