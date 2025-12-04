class CartItem {
  final int id;
  final String name;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
  });
}

abstract class CartRepository {
  Future<List<CartItem>> getItems();
  Future<void> addItem(CartItem item);
  Future<void> clearCart();
  Future<double> getTotal();
  
}

