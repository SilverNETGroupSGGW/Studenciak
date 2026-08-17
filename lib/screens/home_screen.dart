import 'package:flutter/material.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import '../widgets/home_bottom_bar.dart';

class HomeScreen extends StatelessWidget {
  final PouController pouController;

  const HomeScreen({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Room name on top 
        Text(
          'Room X',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Center(
            child: DragTarget<String>(
              onAcceptWithDetails: (details) {
                if (details.data == 'food') {
                  pouController.feed(10);
                }
              },
              builder: (
                context,
                candidateData,
                rejectedData,
              ) {
                return Image(
                  image: const AssetImage(
                    'lib/assets/images/stickman.png',
                  ),
                  width: 200,
                  height: 200,
                );
              },
            )
          ),
        ),

        HomeBottomBar(
          pouController: pouController,
        ),
      ],
    );
  }
}