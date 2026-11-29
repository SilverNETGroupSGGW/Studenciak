import 'package:flutter/material.dart';

import '../models/inventory/inventory_item.dart';
import '../models/item/consumable_item.dart';

class ItemSwipeWidget extends StatefulWidget {
  final List<InventoryItem> items;

  const ItemSwipeWidget({super.key, required this.items});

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
      currentIndex = (currentIndex + 1) % widget.items.length;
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
    final consumableIitem = inventoryItem.item;

    if (consumableIitem is! ConsumableItem) {
      return const SizedBox();
    }

    return SizedBox(
      height: 80,
      child: Center(
        child: Row(
          mainAxisSize:
              MainAxisSize.min, // Row zajmuje tylko tyle miejsca, ile potrzeba
          children: [
            if (widget.items.length > 1) ...[
              IconButton(
                onPressed: previousItem,
                icon: const Icon(Icons.chevron_left, size: 40),
              ),
            ],

            Draggable<ConsumableItem>(
              data: consumableIitem,

              feedback: Image.asset(
                consumableIitem.imagePath,
                width: 60,
                height: 60,
              ),

              childWhenDragging: Opacity(
                opacity: 0.3,
                child: Image.asset(
                  consumableIitem.imagePath,
                  width: 50,
                  height: 50,
                ),
              ),

              child: Image.asset(
                consumableIitem.imagePath,
                width: 50,
                height: 50,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              "x${inventoryItem.quantity}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            if (widget.items.length > 1) ...[
              IconButton(
                onPressed: nextItem,
                icon: const Icon(Icons.chevron_right, size: 40),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
