import 'package:flutter/material.dart';
import '../repositories/product_repository.dart';
import '../repositories/cart_repository.dart';
import '../models/product.dart';
import 'payment_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductRepository _productRepo = ProductRepository();
  final CartRepository _cartRepo = CartRepository();

  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    await _productRepo.insertInitialProducts();
    final result = await _productRepo.getProducts();

    if (!mounted) return;

    setState(() {
      products = result;
    });
  }

  Future<void> _addToCart(int id) async {
    await _cartRepo.addToCart(id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Producto agregado al carrito"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.name),
            subtitle: Text("\$${product.price.toStringAsFixed(2)}"),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () => _addToCart(product.id!),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PaymentScreen(),
              ),
            );
          },
          child: const Text("Ir a pagar"),
        ),
      ),
    );
  }
}