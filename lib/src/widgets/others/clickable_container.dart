import 'package:flutter/material.dart';

import '../../analytics/ds_analytics.dart';
import '../../theme/tokens.dart';

/// Tappable surface with hover/focus fill, click cursor, semantics
/// and analytics. The decoration's corner radius clips the child
/// (anti-aliased) and its border is painted as a foreground
/// decoration above the clip, so square child corners can neither
/// poke past the radius nor cover segments of the outline — the
/// sidebar previews' cut corners (2026-12-14) came from opaque rows
/// painting over a background border with no clip at all.
class ClickableContainer extends StatefulWidget {
  const ClickableContainer({
    super.key,
    this.enabled = true,
    this.onTap,
    this.child,
    this.color,
    this.hoverColor,
    this.height,
    this.width,
    this.constraints,
    this.padding,
    this.margin,
    this.alignment,
    this.decoration,
    this.analyticsLabel,
    this.semanticLabel,
    this.semanticExpanded,
  });

  final bool enabled;
  final void Function()? onTap;
  final Widget? child;
  final Color? color;
  final Color? hoverColor;
  final double? height;
  final double? width;
  final BoxConstraints? constraints;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final BoxDecoration? decoration;

  /// When set, taps emit `component_tap` with this label. Null = silent
  /// (no sensible default: the child content varies). Set it wherever the
  /// tap is a meaningful action; reuse the accessibility label.
  final String? analyticsLabel;

  /// Screen-reader label for icon-only tiles whose visible text sits
  /// outside the tap area. When set, the row is one button node with
  /// this label and the visual subtree is excluded.
  final String? semanticLabel;

  /// Expanded/collapsed state for disclosure toggles (card chevrons).
  final bool? semanticExpanded;

  @override
  State<ClickableContainer> createState() => _ClickableContainerState();
}

class _ClickableContainerState extends State<ClickableContainer> {
  bool _hover = false;

  void _handleTap() {
    if (widget.analyticsLabel != null) {
      DsAnalytics.log('tap',
          component: 'clickable_container', label: widget.analyticsLabel!);
    }
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final BoxDecoration decoration =
        widget.decoration ?? const BoxDecoration();
    final BorderRadius? radius =
        decoration.borderRadius?.resolve(Directionality.of(context));
    final bool hovered = _hover && widget.enabled && widget.onTap != null;
    // Fill/shadow behind the child; the border moves to the
    // foreground decoration so it paints complete, above the clip.
    final BoxDecoration fill = BoxDecoration(
      color: hovered
          ? widget.hoverColor ?? widget.color ?? decoration.color
          : widget.color ?? decoration.color,
      image: decoration.image,
      borderRadius: decoration.borderRadius,
      boxShadow: decoration.boxShadow,
      gradient: decoration.gradient,
      backgroundBlendMode: decoration.backgroundBlendMode,
      shape: decoration.shape,
    );
    final BoxDecoration? outline = decoration.border == null
        ? null
        : BoxDecoration(
            border: decoration.border,
            borderRadius: decoration.borderRadius,
            shape: decoration.shape,
          );
    Widget? child = widget.child;
    if (child != null && radius != null) {
      child = ClipRRect(
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: child,
      );
    }
    final Widget content = MouseRegion(
      cursor: widget.enabled && widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.enabled && widget.onTap != null ? _handleTap : null,
          onHover: (bool value) => setState(() => _hover = value),
          borderRadius: radius,
          // Visible keyboard focus (Phase E), distinct from hover.
          focusColor: context.colors.focusRing.withValues(alpha: 0.18),
          hoverColor: Colors.transparent,
          splashColor: context.colors.focusRing.withValues(alpha: 0.12),
          child: AnimatedContainer(
            duration: AppMotion.durationFor(context, AppMotion.fast),
            curve: AppMotion.curve,
            height: widget.height,
            width: widget.width,
            constraints: widget.constraints,
            padding: widget.padding,
            margin: widget.margin,
            alignment: widget.alignment,
            decoration: fill,
            foregroundDecoration: outline,
            child: child,
          ),
        ),
      ),
    );
    if (widget.semanticLabel == null) return content;
    return Semantics(
      container: true,
      button: widget.onTap != null,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      expanded: widget.semanticExpanded,
      onTap: widget.enabled && widget.onTap != null ? _handleTap : null,
      child: ExcludeSemantics(child: content),
    );
  }
}
