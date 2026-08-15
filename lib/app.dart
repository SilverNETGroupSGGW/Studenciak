import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/screens/home_screen.dart';

class PouApp extends StatelessWidget {
  final PouController pouController;

  const PouApp({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(
        pouController: pouController,
      ),
    );
  }
}