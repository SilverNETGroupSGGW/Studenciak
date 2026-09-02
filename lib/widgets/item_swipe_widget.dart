import 'package:flutter/material.dart';
import '../models/inventory_item.dart';

class ItemSwipeWidget extends StatefulWidget {
  final List<InventoryItem> items;

  const ItemSwipeWidget({
    super.key,
    required this.items,
  });

  @override
  State<ItemSwipeWidget> createState() => _ItemSwipeWidgetState();
}

class _ItemSwipeWidgetState extends State<ItemSwipeWidget> {
  int currentIndex = 0;

  void previousItem() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + widget.items.length) % widget.items.length;
    });
  }

  void nextItem() {
    setState(() {
      currentIndex =
          (currentIndex + 1) % widget.items.length;
    });
  }

  @override
  void didUpdateWidget(covariant ItemSwipeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.items.isEmpty) {
      currentIndex = 0;
      return;
    }

    if (currentIndex >= widget.items.length) {
      currentIndex = widget.items.length - 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox();
    }

    final inventoryItem = widget.items[currentIndex];

    return  SizedBox(
      height: 80,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min, // Row zajmuje tylko tyle miejsca, ile potrzeba
          children: [
            // LEWA STRZAŁKA
            IconButton(
              onPressed: previousItem,
              icon: const Icon(
                Icons.chevron_left,
                size: 40,
              ),
            ),

            // oddzielnie dragable jako child, żeby nie było problemów z drag and drop
            // ITEM
            Draggable<InventoryItem>(
              data: inventoryItem,

              feedback: Image.asset(
                inventoryItem.item.imagePath,
                width: 60,
                height: 60,
              ),

              childWhenDragging: Opacity(
                opacity: 0.3,
                child: Image.asset(
                  inventoryItem.item.imagePath,
                  width: 50,
                  height: 50,
                ),
              ),

              child: Image.asset(
                inventoryItem.item.imagePath,
                width: 50,
                height: 50,
              ),
            ),
            // QUANTITY
            Text(
              "x${inventoryItem.quantity}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            // PRAWA STRZAŁKA
            IconButton(
              onPressed: nextItem,
              icon: const Icon(
                Icons.chevron_right,
                size: 40,
              ),
            ),
          ],
        ),
      ),
);
  }
}