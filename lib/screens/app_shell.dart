import 'package:flutter/material.dart';

import '../controllers/pou_controller.dart';
import '../widgets/feature_bar.dart';

class AppShell extends StatelessWidget {
  final PouController pouController;
  final Widget child;

  const AppShell({
    super.key,
    required this.pouController,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 117, 212, 16),
      body: SafeArea(
        child: Column(
          children: [
            FeatureBar(
              pouController: pouController,
            ),

            Expanded(
              child: child,
            ),

            //dolny pasek nawigacyjny
          
          ],
        ),
      ),
    );
  }
}