import 'package:flutter/material.dart';
import '../repositories/cart_repository.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final CartRepository _cartRepo = CartRepository();
  double total = 0;

  @override
  void initState() {
    super.initState();
    _loadTotal();
  }

  Future<void> _loadTotal() async {
    final result = await _cartRepo.calculateTotal();

    if (!mounted) return;

    setState(() {
      total = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pago")),
      body: Center(
        child: Text(
          "Total a pagar: \$${total.toStringAsFixed(2)}",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}