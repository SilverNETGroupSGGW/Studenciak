import 'dart:async';
import 'package:flutter/material.dart';

class HungerAnimation extends StatefulWidget {
  const HungerAnimation({super.key});

  @override
  State<HungerAnimation> createState() => _HungerAnimationState();
}

class _HungerAnimationState extends State<HungerAnimation> {
  int currentFrame = 0;

  static const frames = [
    'lib/assets/images/student/s1.png',
    'lib/assets/images/student/s2.png',
    'lib/assets/images/student/s3.png',
  ];

  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(milliseconds: 300), (_) {
      if (!mounted) return;

      setState(() {
        currentFrame = (currentFrame + 1) % frames.length;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      frames[currentFrame],
      key: ValueKey(frames[currentFrame]),
      width: 200,
      height: 300,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );
  }
}
