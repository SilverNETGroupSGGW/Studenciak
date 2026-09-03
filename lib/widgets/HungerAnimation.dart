import 'package:flutter/material.dart';
import 'dart:async';

class HungerAnimation extends StatefulWidget {
  const HungerAnimation({super.key});

  @override
  State<HungerAnimation> createState() => _HungerAnimationState();
}

class _HungerAnimationState extends State<HungerAnimation> {
  int currentFrame = 0;

  final frames = [
    //image path1,
    //image path2,
    //image path3,
    //dodam później
  ];

  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(milliseconds: 300), (_) {
        setState(() {
          currentFrame = (currentFrame + 1) % frames.length;
        });
      }
    );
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
      fit: BoxFit.contain,
    );
  }
}