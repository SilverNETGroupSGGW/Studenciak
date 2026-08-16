import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/screens/app_shell.dart';


class HomeScreen extends StatelessWidget {
  final PouController pouController;

  const HomeScreen({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return AppShell(
      pouController: pouController,
      child: const Center(
        child: Image(
          image: AssetImage('lib/assets/images/stickman.png'),
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}