import 'package:flutter/material.dart';
import 'product_repository.dart';
import 'product_service.dart';

class ProductPage extends StatefulWidget {
  final ProductService productService;

  const ProductPage({super.key, required this.productService});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List<Product> _products = [];
  double _total = 0;
  bool _isLoading = false;
  String? _error;

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final total = await widget.productService.getTotalPrice();
      setState(() {
        _total = total;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Impossible de charger les produits';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Boutique Pêche')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) const CircularProgressIndicator(),
            if (_total > 0) Text('Total: $_total €', style: const TextStyle(fontSize: 24)),
            if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadProducts,
              child: const Text('Voir le total'),
            ),
          ],
        ),
      ),
    );
  }
}