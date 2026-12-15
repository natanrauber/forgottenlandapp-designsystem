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
    // The InkWell sits INSIDE the filled AnimatedContainer, on its
    // own transparent Material (the GroupedListRow structure): ink
    // features paint on the Material surface below the InkWell's
    // child, so with the InkWell outside, the opaque fill covered
    // the keyboard-focus tint and the splash completely — Tab focus
    // was invisible on every opaque surface (sidebar previews,
    // menu/grid buttons). Padding/alignment move to the inner
    // Container so the ink covers the padding too and the child
    // keeps its exact layout; callers pass both statically, so
    // losing AnimatedContainer's padding/alignment animation (the
    // fill/size animation stays) changes nothing in practice.
    final Widget content = MouseRegion(
      cursor: widget.enabled && widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: AnimatedContainer(
        duration: AppMotion.durationFor(context, AppMotion.fast),
        curve: AppMotion.curve,
        height: widget.height,
        width: widget.width,
        constraints: widget.constraints,
        margin: widget.margin,
        decoration: fill,
        foregroundDecoration: outline,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.enabled && widget.onTap != null ? _handleTap : null,
            onHover: (bool value) => setState(() => _hover = value),
            // Clip the ink to the surface shape, not its bounds.
            borderRadius:
                decoration.shape == BoxShape.circle ? null : radius,
            customBorder: decoration.shape == BoxShape.circle
                ? const CircleBorder()
                : null,
            // Visible keyboard focus (Phase E), distinct from hover.
            focusColor: context.colors.focusRing.withValues(alpha: 0.18),
            hoverColor: Colors.transparent,
            splashColor: context.colors.focusRing.withValues(alpha: 0.12),
            // The splash already carries the press feedback; the
            // default highlight would double-tint above the fill.
            highlightColor: Colors.transparent,
            child: Container(
              padding: widget.padding,
              alignment: widget.alignment,
              child: child,
            ),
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
