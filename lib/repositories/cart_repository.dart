import '../core/database/app_database.dart';

class CartRepository {
  Future<void> addToCart(int productId) async {
    final db = await AppDatabase.instance.database;
    await db.insert('cart_items', {
      'product_id': productId,
      'quantity': 1,
    });
  }

  Future<double> calculateTotal() async {
    final db = await AppDatabase.instance.database;

    final result = await db.rawQuery('''
      SELECT SUM(products.price * cart_items.quantity) as total
      FROM cart_items
      INNER JOIN products ON products.id = cart_items.product_id
    ''');

    return result.first['total'] != null
        ? result.first['total'] as double
        : 0.0;
  }
}