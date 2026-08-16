import 'package:flutter/material.dart';
import '../models/pou.dart';

class MoneyWidget extends StatelessWidget {
  final Pou pou;

  const MoneyWidget({
    super.key, 
    required this.pou
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'lib/assets/icons/money.png',
          width: 32,
          height: 32,
        ),
        const SizedBox(width: 4),
        Text(
          '${pou.money}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}