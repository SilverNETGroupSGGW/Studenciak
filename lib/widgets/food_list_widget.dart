import 'package:flutter/material.dart';
import '../../models/inventory/inventory_item.dart';

class FoodListWidget extends StatelessWidget {
  final List<InventoryItem> foodItems;

  const FoodListWidget({super.key, required this.foodItems});

  Widget _buildFoodList() {
    if (foodItems.isEmpty) {
      return const Center(
        child: Text(
          'Lodówka jest pusta. Kup coś w sklepie!',
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: foodItems.length,
      itemBuilder: (context, index) {
        final inventoryItem = foodItems[index];
        return ListTile(
          leading: Image.asset(
            inventoryItem.item.imagePath,
            width: 50,
            height: 50,
          ),
          title: Text(inventoryItem.item.name),
          subtitle: Text('Ilość: ${inventoryItem.quantity}'),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 350,
        height: 500,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Twoje jedzenie',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(child: _buildFoodList()),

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
