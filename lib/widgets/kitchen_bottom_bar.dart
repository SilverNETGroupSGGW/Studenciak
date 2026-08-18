import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../models/test_const/item_list.dart';
import 'item_list_widget.dart';

class KitchenBottomBar extends StatelessWidget {
  final PouController pouController;

  const KitchenBottomBar({
    super.key,
    required this.pouController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.white.withValues(alpha: 0.4),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              // TODO: sth
            },
            icon: const Icon(Icons.cleaning_services),
          ),

          Expanded(
            child: ItemListWidget(
              items: itemList,
            ),
          ),

          IconButton(
            onPressed: () {
              // TODO: sth
            },
            icon: const Icon(Icons.sports_esports),
          ),
        ],
      ),
    );
  }
}