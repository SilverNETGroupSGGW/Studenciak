import 'package:flutter/material.dart';

class FeatureBox extends StatelessWidget {
  final double value; // 0.0 - 1.0
  final Widget icon;

  const FeatureBox({
    super.key,
    required this.value,
    required this.icon,
  });

  Color get fillColor {
    final value = this.value.clamp(0.0, 1.0);

    if (value >= 0.5) {
      // 50% -> żółty, 100% -> zielony
      return Color.lerp(
        Colors.yellow,
        Colors.green,
        (value - 0.5) * 2,
      )!;
    } else {
      // 0% -> czerwony, 50% -> żółty
      return Color.lerp(
        Colors.red,
        Colors.yellow,
        value * 2,
      )!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final normalizedValue = value.clamp(0.0, 1.0);

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            // Tło
            Container(
              color: Colors.grey.shade300,
            ),

            // Wypełnienie
            Align(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                heightFactor: normalizedValue,
                widthFactor: 1,
                child: Container(
                  color: fillColor,
                ),
              ),
            ),

            // Ikona
            Center(
              child: icon,
            ),
          ],
        ),
      ),
    );
  }
}