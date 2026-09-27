import 'package:flutter/material.dart';
import 'package:pou_student/models/pou.dart';

class StatusScreen extends StatelessWidget {
  final Pou pou;

  const StatusScreen({super.key, required this.pou});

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
              'Status studenta',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Text('Zdrowie: ${pou.hp}'),
            Text('Energia: ${pou.energy}'),
            Text('Głód: ${pou.hunger}'),
            Text('Szczęście: ${pou.happiness}'),
            Text('Waga: ${pou.weight}'),
            Text('Czystość: ${pou.cleanliness}'),
            Text('Edukacja: ${pou.education}'),
            Text('Doświadczenie: ${pou.experience}'),

            Text('Śpi: ${pou.isSleeping ? "Tak" : "Nie"}'),
            Text('Bierze prysznic: ${pou.isTakingShower ? "Tak" : "Nie"}'),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Zamknij'),
            ),
          ],
        ),
      ),
    );
  }
}
