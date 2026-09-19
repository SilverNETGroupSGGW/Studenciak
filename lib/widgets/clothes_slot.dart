import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class ClothesSlot extends StatelessWidget {
  const ClothesSlot({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(
          color: Colors.black12,
          width: 1.5,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: const Center(
          child: Icon(
            Icons.add_photo_alternate_outlined,
            color: Colors.black12,
            size: 32,
          ),
        ),
      ),
    );
  }
}
