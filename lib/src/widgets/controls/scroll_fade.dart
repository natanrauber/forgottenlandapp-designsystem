import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../tokens/tokens.dart';

/// Horizontal scroll affordance: bgDefault gradient on each edge that
/// still hides content. [builder] receives the controller to attach
/// to the scrollable (segmented control, filter dropdown rows).
class ScrollFade extends StatefulWidget {
  const ScrollFade({super.key, required this.builder});
  final Widget Function(ScrollController controller) builder;
  @override
  State<ScrollFade> createState() => _ScrollFadeState();
}

class _ScrollFadeState extends State<ScrollFade> {
  final ScrollController _scroll = ScrollController();
  bool _left = false;
  bool _right = false;

  void _update() {
    if (!_scroll.hasClients) return;
    final ScrollPosition pos = _scroll.position;
    final bool left = pos.pixels > 1;
    final bool right = pos.pixels < pos.maxScrollExtent - 1;
    if (left != _left || right != _right) {
      setState(() {
        _left = left;
        _right = right;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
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
  Widget build(BuildContext context) =>
      NotificationListener<ScrollNotification>(
        onNotification: (_) {
          _update();
          return false;
        },
        child: Stack(children: <Widget>[
          widget.builder(_scroll),
          if (_left) _fade(true),
          if (_right) _fade(false),
        ]),
      );
}
