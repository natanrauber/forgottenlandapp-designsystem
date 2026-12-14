import 'package:flutter/material.dart';
import '../../theme/tokens.dart';

class Shimmer extends StatefulWidget {
  const Shimmer({
    super.key,
    this.child,
  });

  static ShimmerState? of(BuildContext context) => context.findAncestorStateOfType<ShimmerState>();

  final Widget? child;

  @override
  ShimmerState createState() => ShimmerState();
}

class ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  // The ancestor Shimmer is mounted permanently (e.g. around the whole
  // home page), so the controller must only repeat while at least one
  // descendant ShimmerLoading is actually loading. Descendants register
  // themselves here; at zero the animation stops instead of ticking
  // (and scheduling frames) forever behind static content.
  int _activeLoaders = 0;
  bool _reducedMotion = false;

  void _registerLoader() {
    _activeLoaders++;
    _syncAnimation();
  }

  void _unregisterLoader() {
    if (_activeLoaders > 0) _activeLoaders--;
    _syncAnimation();
  }

  void _syncAnimation() {
    if (_reducedMotion || _activeLoaders == 0) {
      _shimmerController.stop();
    } else if (!_shimmerController.isAnimating) {
      _shimmerController.repeat(
          min: -0.5, max: 1.5, period: const Duration(milliseconds: 1000));
    }
  }

  @override
  void initState() {
    super.initState();

    _shimmerController = AnimationController.unbounded(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduced motion: static placeholder, no sweeping gradient.
    _reducedMotion = AppMotion.reducedMotion(context);
    _syncAnimation();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  LinearGradient get gradient {
    final AppThemeTokens colors = context.colors;
    return LinearGradient(
      colors: <Color>[colors.bgPaper, colors.bgDefault, colors.bgPaper],
      stops: const <double>[0.1, 0.3, 0.4],
      begin: const Alignment(-1.5, -0.2),
      end: const Alignment(1.5, 0.2),
      transform:
          _SlidingGradientTransform(slidePercent: _shimmerController.value),
    );
  }

  bool get isSized => (context.findRenderObject()! as RenderBox).hasSize;

  Size get size => (context.findRenderObject()! as RenderBox).size;

  Offset getDescendantOffset({
    required RenderBox descendant,
    Offset offset = Offset.zero,
  }) {
    final RenderBox shimmerBox = context.findRenderObject()! as RenderBox;
    return descendant.localToGlobal(offset, ancestor: shimmerBox);
  }

  Listenable get shimmerChanges => _shimmerController;

  @override
  Widget build(BuildContext context) => widget.child ?? const SizedBox();
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform({
    required this.slidePercent,
  });

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) => Matrix4.translationValues(
        bounds.width * slidePercent,
        0.0,
        0.0,
      );
}

class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({
    super.key,
    required this.isLoading,
    required this.child,
  });

  final bool isLoading;
  final Widget child;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  Listenable? _shimmerChanges;
  ShimmerState? _registeredShimmer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_shimmerChanges != null) {
      _shimmerChanges!.removeListener(_onShimmerChange);
    }
    _shimmerChanges = Shimmer.of(context)?.shimmerChanges;
    if (_shimmerChanges != null) {
      _shimmerChanges!.addListener(_onShimmerChange);
    }
    _syncRegistration();
  }

  @override
  void didUpdateWidget(ShimmerLoading oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLoading != widget.isLoading) _syncRegistration();
  }

  // Keep the ancestor's active-loader count in step with isLoading so
  // its controller repeats only while something is loading.
  void _syncRegistration() {
    final ShimmerState? shimmer = widget.isLoading ? Shimmer.of(context) : null;
    if (_registeredShimmer == shimmer) return;
    _registeredShimmer?._unregisterLoader();
    _registeredShimmer = shimmer;
    _registeredShimmer?._registerLoader();
  }

  @override
  void dispose() {
    _registeredShimmer?._unregisterLoader();
    _registeredShimmer = null;
    _shimmerChanges?.removeListener(_onShimmerChange);
    super.dispose();
  }

  void _onShimmerChange() {
    if (widget.isLoading) {
      setState(() {
        // update the shimmer painting.
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) return widget.child;
    if (Shimmer.of(context) == null) return widget.child;
    if (context.findRenderObject() == null) return widget.child;

    // Collect ancestor shimmer info.
    final ShimmerState shimmer = Shimmer.of(context)!;
    if (!shimmer.isSized) {
      // The ancestor Shimmer widget has not laid
      // itself out yet. Return an empty box.
      return const SizedBox();
    }
    final Size shimmerSize = shimmer.size;
    final LinearGradient gradient = shimmer.gradient;
    final Offset offsetWithinShimmer = shimmer.getDescendantOffset(
      descendant: context.findRenderObject()! as RenderBox,
    );

    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (Rect bounds) => gradient.createShader(
        Rect.fromLTWH(
          -offsetWithinShimmer.dx,
          -offsetWithinShimmer.dy,
          shimmerSize.width,
          shimmerSize.height,
        ),
      ),
      child: widget.child,
    );
  }
}
