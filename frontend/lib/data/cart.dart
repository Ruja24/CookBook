class CartItem {
  final String name;

  final double price;

  final int? grams; // null = fixed product, non-null = weighted purchase

  const CartItem({required this.name, required this.price, this.grams});
}

class Cart {
  static final List<CartItem> items = [];

  static void addItem(CartItem item) {
    items.add(item);
  }

  static void clear() {
    items.clear();
  }

  static double get total => items.fold(0.0, (sum, item) => sum + item.price);
}
