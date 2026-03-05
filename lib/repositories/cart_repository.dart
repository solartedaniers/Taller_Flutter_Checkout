import '../core/database/app_database.dart';

class CartRepository {

  Future<void> addToCart(int productId) async {
    final db = await AppDatabase.instance.database;

    await db.insert('cart', {
      'productId': productId,
    });
  }

  Future<double> calculateTotal() async {
    final db = await AppDatabase.instance.database;

    final result = await db.rawQuery('''
      SELECT SUM(products.price) as total
      FROM cart
      INNER JOIN products
      ON cart.productId = products.id
    ''');

    final total = result.first['total'];

    if (total == null) return 0.0;

    return total as double;
  }

  Future<void> clearCart() async {
    final db = await AppDatabase.instance.database;
    await db.delete('cart');
  }
}