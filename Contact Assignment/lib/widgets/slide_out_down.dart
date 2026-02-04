import 'package:flutter/material.dart';

class SlideOutDown extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double from;
  final Curve curve;

  const SlideOutDown({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 600),
    this.from = 100,
    this.curve = Curves.easeIn,
  });

  @override
  State<SlideOutDown> createState() => _SlideOutDownState();
}

class _SlideOutDownState extends State<SlideOutDown>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = Tween<double>(begin: 0, end: widget.from)
        .animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
