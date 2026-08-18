import 'package:flutter/material.dart';
import '../models/inventory_item.dart';
import '../models/game_item.dart';

class ItemListWidget extends StatefulWidget {
  final List<InventoryItem> items;

  const ItemListWidget({
    super.key,
    required this.items,
  });

  @override
  State<ItemListWidget> createState() => _ItemListWidgetState();
}

class _ItemListWidgetState extends State<ItemListWidget> {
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
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox();
    }

    final item = widget.items[currentIndex].item;
    final quantity = widget.items[currentIndex].quantity;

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
            Draggable<GameItem>(
              data: item,
              feedback: Image.asset(
                item.imagePath,
                width: 60,
                height: 60,
              ),
              childWhenDragging: Opacity(
                opacity: 0.3,
                child: Image.asset(
                  item.imagePath,
                  width: 50,
                  height: 50,
                ),
              ),
              child: Image.asset(
                item.imagePath,
                width: 50,
                height: 50,
              ),
            ),
            // QUANTITY
            Text(
              'x$quantity',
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