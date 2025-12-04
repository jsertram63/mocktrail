import 'cart_repository.dart';

class CartService {
  final CartRepository repository;

  CartService(this.repository);

  Future<double> getTotal() async{
    final cartItems =  await repository.getItems(); 
    double total = 0;
    for(final item in cartItems){
      total += item.price * item.quantity;
    }
   return total;
  }

  Future<int> getTotalQuantity() async {
     final cartItems =  await repository.getItems(); 
    int total = 0;
    for(final item in cartItems){
      total += item.quantity;
    }
   return total;

  }

  Future<bool> isEmpty() async {
    final cartItems = await repository.getItems();
    return true ? cartItems.isNotEmpty : false;
    
  }

  Future<void> clearCartIfEmpty() async {
  final items = await repository.getItems();
  if (items.isEmpty) {
    await repository.clearCart();
  }
}

  
Future<void> addToCart(CartItem item) async {
  await repository.addItem(item);
}
  

  // On va écrire les méthodes APRÈS les tests !
}