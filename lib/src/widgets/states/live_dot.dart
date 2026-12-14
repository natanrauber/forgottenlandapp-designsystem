import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

/// Pulsing live/online dot, centralized from the client's
/// BlinkingCircle. App-state wiring (pause while loading) stays in the
/// client wrapper via [animated]; rendering/animation are identical:
/// 1500ms fade, repeating in reverse.
class LiveDot extends StatefulWidget {
  const LiveDot({
    super.key,
    this.size = 10,
    this.color,
    this.animated = true,
  });

  final double size;
  /// Null = themed success token.
  final Color? color;
  final bool animated;

  @override
  State<LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<LiveDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  void _syncAnimation() {
    // Reduced motion: solid dot, no pulse (Phase E).
    final bool shouldAnimate =
        widget.animated && !AppMotion.reducedMotion(context);
    if (shouldAnimate && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!shouldAnimate && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(LiveDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimation();
  }

  @override
  Widget build(BuildContext context) {
    final Widget body = Container(
      height: widget.size,
      width: widget.size,
      decoration: BoxDecoration(
        color: widget.color ?? context.colors.success,
        shape: BoxShape.circle,
      ),
    );
    // Decoration only: the containing row announces online status.
    if (!widget.animated || AppMotion.reducedMotion(context)) {
      return ExcludeSemantics(child: body);
    }
    return ExcludeSemantics(
      child: FadeTransition(opacity: _controller, child: body),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
