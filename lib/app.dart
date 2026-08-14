import 'package:flutter/material.dart';
import 'package:pou_student/screens/home.dart';

class PouApp extends StatelessWidget {
  const PouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}