import 'package:flutter/material.dart';
import 'package:pou_student/screens/home.dart';
import 'repositiories/pou_repository.dart';

class PouApp extends StatelessWidget {
  final PouRepository pouRepository;

  const PouApp({
    super.key,
    required this.pouRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(
        pouRepository: pouRepository,
      ),
    );
  }
}