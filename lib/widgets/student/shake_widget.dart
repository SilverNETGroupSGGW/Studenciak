import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class ShakeWidget extends StatefulWidget {
  final Widget child;
  final bool isShaking;

  const ShakeWidget({
    super.key,
    required this.child,
    this.isShaking = false,
  });

  @override
  State<ShakeWidget> createState() => _ShakeWidgetState();
}

class _ShakeWidgetState extends State<ShakeWidget> {
  Timer? _timer;
  final Random _random = Random();

  double dx = 0.0;
  double dy = 0.0;

  @override
  void initState() {
    super.initState();
    _checkShaking();
  }

  @override
  void didUpdateWidget(covariant ShakeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isShaking != oldWidget.isShaking) {
      _checkShaking();
    }
  }

  void _checkShaking() {
    if (widget.isShaking) {
      _startShaking();
    } else {
      _stopShaking();
    }
  }

  void _startShaking() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (!mounted) return;

      setState(() {
        dx = (_random.nextDouble() * 5) - 2.5;
        dy = (_random.nextDouble() * 5) - 2.5;
      });
    });
  }

  void _stopShaking() {
    _timer?.cancel();
    _timer = null;
    if (dx != 0.0 || dy != 0.0) {
      setState(() {
        dx = 0.0;
        dy = 0.0;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isShaking) {
      return widget.child;
    }

    return Transform.translate(
      offset: Offset(dx, dy),
      child: widget.child,
    );
  }
}
