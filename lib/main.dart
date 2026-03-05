import 'package:flutter/material.dart';
import 'screens/product_list_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CheckoutApp());
}

class CheckoutApp extends StatelessWidget {
  const CheckoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme(),
      home: const ProductListScreen(),
    );
  }
}