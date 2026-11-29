import 'package:flutter/material.dart';

class RoomBottomBar extends StatelessWidget {
  final Widget left;
  final Widget center;
  final Widget right;

  const RoomBottomBar({
    super.key,
    required this.left,
    required this.center,
    required this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white.withValues(alpha: 0.4),
      child: Row(
        children: [
          left,
          Expanded(
            child: Center(
              child: FittedBox(fit: BoxFit.scaleDown, child: center),
            ),
          ),
          right,
        ],
      ),
    );
  }
}
