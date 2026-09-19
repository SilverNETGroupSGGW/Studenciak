import 'package:flutter/material.dart';

class ExperienceWidget extends StatelessWidget {
  final int experience;

  const ExperienceWidget({
    super.key, 
    required this.experience,
  });

  String experienceDisplayHandler(int value){
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    } else {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'lib/assets/icons/exp.png',
          width: 32,
          height: 32,
        ),
        const SizedBox(width: 4),
        Text(
          experienceDisplayHandler(experience),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}