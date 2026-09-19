import 'package:flutter/material.dart';
import '../models/clothes_item.dart';
import '../models/category_tile.dart';

class ClothesListWidget extends StatelessWidget{
  final ValueChanged<ClothesCategory> onCategorySelected;
  final VoidCallback? onClose;

   const ClothesListWidget({
     super.key,
     //required this.ownedClothes,
     required this.onCategorySelected,
     this.onClose,
   });

   static const List<ClothesItem> items = [
     ClothesItem(
       category: ClothesCategory.hats,
       label: 'Hats',
       assetPath: 'lib/assets/icons/clothes_icons/hat_icon.png',
     ),
     ClothesItem(
       category: ClothesCategory.tShirts,
       label: 'T-shirts',
       assetPath: 'lib/assets/icons/clothes_icons/tshirt_icon.png',
     ),
     ClothesItem(
       category: ClothesCategory.hoodies,
       label: 'Hoodies',
       assetPath: 'lib/assets/icons/clothes_icons/hoodie_icon.png',
     ),
     ClothesItem(
       category: ClothesCategory.jackets,
       label: 'Jackets',
       assetPath: 'lib/assets/icons/clothes_icons/jacket_icon.png',
     ),
     ClothesItem(
       category: ClothesCategory.pants,
       label: 'Pants',
       assetPath: 'lib/assets/icons/clothes_icons/pants_icon.png',
     ),
     ClothesItem(
       category: ClothesCategory.shoes,
       label: 'Shoes',
       assetPath: 'lib/assets/icons/clothes_icons/shoe_icon.png',
     ),
   ];

   @override
   Widget build(BuildContext context) {
     return Material(
       color: Colors.white,
       borderRadius: BorderRadius.circular(32),
       clipBehavior: Clip.antiAlias,
       child: Padding(
         padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
         child: Column(
           children: [
             Text(
               'Clothes',
               style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                 fontWeight: FontWeight.bold,
                 color: Colors.black,
               ),
             ),
             const SizedBox(height: 28),
             Expanded(
               child: GridView.builder(
                 itemCount: items.length,
                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                   crossAxisCount: 2,
                   crossAxisSpacing: 16,
                   mainAxisSpacing: 20,
                   childAspectRatio: 1,
                 ),
                 itemBuilder: (context, index) {
                   final item = items[index];
                   return CategoryTile(
                     item: item,
                     onTap: () => onCategorySelected(item.category),
                   );
                 },
               ),
             ),
             const SizedBox(height: 16),
             FilledButton.tonal(
               onPressed: onClose ?? () => Navigator.of(context).pop(),
               style: FilledButton.styleFrom(
                 padding: const EdgeInsets.symmetric(
                   horizontal: 34,
                   vertical: 14,
                 ),
               ),
               child: const Text('Close'),
             ),
           ],
         ),
       ),
     );
   }
}