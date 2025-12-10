// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

class BouncingButton extends StatefulWidget {
  final VoidCallback? onPress;
  final Widget child;
  final HitTestBehavior? behavior;
  final bool isDisabled;

  const BouncingButton({
    super.key,
    required this.onPress,
    required this.child,
    this.behavior,
    this.isDisabled = false,
  });

  @override
  State<BouncingButton> createState() => _BouncingButtonState();
}

class _BouncingButtonState extends State<BouncingButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    _scale = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void _press() {
    if (_pressed || widget.isDisabled) return;
    _pressed = true;
    _controller.forward();
  }

  void _release({bool trigger = true}) async {
    if (!_pressed) return;
    _pressed = false;

    // Минимум один frame для mouse
    if (_controller.value < 1.0) {
      await Future.delayed(const Duration(milliseconds: 40));
    }

    _controller.reverse();

    if (trigger && !widget.isDisabled) {
      widget.onPress?.call();
    }
  }

  void _cancel() {
    if (!_pressed) return;
    _pressed = false;
    _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.behavior ?? HitTestBehavior.opaque,
      onTapDown: (_) => _press(),
      onTapUp: (_) => _release(trigger: true),
      onTapCancel: _cancel,
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) {
          return Transform.scale(scale: _scale.value, child: child);
        },
        child: widget.child,
      ),
    );
  }
}
