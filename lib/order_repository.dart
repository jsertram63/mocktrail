class Order {
  final int id;
  final String customerName;
  final double amount;
  final bool isPaid;

  Order({
    required this.id,
    required this.customerName,
    required this.amount,
    required this.isPaid,
  });
}

abstract class OrderRepository {
  Future<Order> getOrder(int id);
  Future<List<Order>> getOrdersByCustomer(String customerName);
  Future<void> deleteOrder(int id);
}