import 'dart:async';

import 'product_repository.dart';

class ProductService {
  final ProductRepository repository;

  ProductService(this.repository);

  Future<double> getProductPrice(int id) async {
    final product = await repository.getProduct(id);
    return product.price;
  }

  Future<double> getTotalPrice() async {
    final products = await repository.getAllProducts();
    return products.fold<double>(0.0, (sum, product) => sum + product.price);
  }
}