

class Product {
  final int id;
  final String name;
  final double price;

  Product({required this.id, required this.name, required this.price});
}

abstract class ProductRepository {


  Future<Product> getProduct(int id);
  Future<List<Product>> getAllProducts();
}