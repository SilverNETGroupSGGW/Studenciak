import 'package:flutter/material.dart';

class ShopWindowDialog extends StatefulWidget {
  const ShopWindowDialog({super.key});

  @override
  State<ShopWindowDialog> createState() =>
      _ShopWindowDialogState();
}

class _ShopWindowDialogState extends State<ShopWindowDialog> {
  String selectedCategory = 'Hats';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 360,
        height: MediaQuery.sizeOf(context).height * 0.8,
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              "Clothes",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              )
            ),

            DropdownButton<String>(
              value: selectedCategory,
              items: const [
                DropdownMenuItem(value: 'Hats', child: Text('Hats')),
                DropdownMenuItem(value: 'T-shirts', child: Text('T-shirts')),
                DropdownMenuItem(value: 'Hoodies', child: Text('Hoodies')),
                DropdownMenuItem(value: 'Jackets', child: Text('Jackets')),
                DropdownMenuItem(value: 'Pants', child: Text('Pants')),
                DropdownMenuItem(value: 'Shoes', child: Text('Shoes')),
              ],
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    selectedCategory = newValue;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}