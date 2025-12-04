import 'order_repository.dart';

class OrderService {
  final OrderRepository repository;

  OrderService(this.repository);

  // Retourne le montant d'une commande
  Future<double> getOrderAmount(int id) async {
    final order = await repository.getOrder(id);
    return order.amount;
  }

  // Retourne le total des commandes payées d'un client
  Future<double> getPaidTotalByCustomer(String customerName) async {
    final orders = await repository.getOrdersByCustomer(customerName);
    return orders
        .where((order) => order.isPaid)
        .fold<double>(0.0, (sum, order) => sum + order.amount);
  }

  // Supprime une commande et retourne true si réussi
  Future<bool> removeOrder(int id) async {
    try {
      await repository.deleteOrder(id);
      return true;
    } catch (e) {
      return false;
    }
  }
}