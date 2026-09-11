import 'package:flutter/material.dart';
import 'package:pou_student/models/pou.dart';


class StatusScreen extends StatelessWidget {
  final Pou pou;

  const StatusScreen({
    super.key,
    required this.pou,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Student Status',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text('HP: ${pou.hp}'),
            Text('Energy: ${pou.energy}'),
            Text('Hunger: ${pou.hunger}'),
            Text('Happiness: ${pou.happiness}'),
            Text('Weight: ${pou.weight}'),
            Text('Cleanliness: ${pou.cleanliness}'),
            Text('Education: ${pou.education}'),
            Text('Experience: ${pou.experience}'),

            Text('Is sleeping: ${pou.isSleeping ? "Yes" : "No"}'),
            Text('Is taking shower: ${pou.isTakingShower ? "Yes" : "No"}'),
            Text('Is learning: ${pou.isLearning ? "Yes" : "No"}'),


            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    ); 
  }
}