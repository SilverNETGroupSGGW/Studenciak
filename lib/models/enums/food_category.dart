enum FoodCategory {
  fruits('Owoce', 'assets/icons/food/apple.png'),
  fastFood('Fast food', 'assets/icons/food/burger.png'),
  drinks('Napoje', 'assets/icons/food/beer.png');

  final String label;
  final String iconPath;

  const FoodCategory(this.label, this.iconPath);
}
