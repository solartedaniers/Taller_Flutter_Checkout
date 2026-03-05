import '../core/database/app_database.dart';
import '../models/product.dart';

class ProductRepository {

  Future<void> insertInitialProducts() async {
    final db = await AppDatabase.instance.database;

    final countResult =
        await db.rawQuery('SELECT COUNT(*) as count FROM products');

    final count = countResult.first['count'] as int;

    if (count > 0) return;

    final products = [
      Product(name: "iPhone 15", price: 999.99, image: "iphone.png"),
      Product(name: "MacBook Pro", price: 1999.99, image: "macbook.png"),
      Product(name: "AirPods Pro", price: 249.99, image: "airpods.png"),
      Product(name: "Apple Watch", price: 399.99, image: "watch.png"),
      Product(name: "iPad Pro", price: 899.99, image: "ipad.png"),
    ];

    for (var product in products) {
      await db.insert('products', product.toMap());
    }
  }

  Future<List<Product>> getProducts() async {
    final db = await AppDatabase.instance.database;
    final result = await db.query('products');
    return result.map((e) => Product.fromMap(e)).toList();
  }
}