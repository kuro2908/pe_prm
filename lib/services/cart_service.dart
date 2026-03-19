import '../core/database_helper.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  final DatabaseHelper _dbHelper;

  CartService(this._dbHelper);

  Future<List<CartItem>> getCartItems() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT ci.id, ci.quantity,
             p.id as product_id, p.name, p.price, p.orig_price, p.image_url
      FROM cart_items ci
      JOIN products p ON p.id = ci.product_id
    ''');
    return rows.map((row) {
      final product = Product(
        id: row['product_id'] as int,
        name: row['name'] as String,
        price: (row['price'] as num).toDouble(),
        origPrice: (row['orig_price'] as num).toDouble(),
        imageUrl: row['image_url'] as String,
      );
      return CartItem(
        id: row['id'] as int,
        product: product,
        quantity: row['quantity'] as int,
      );
    }).toList();
  }

  Future<void> updateQuantity(int cartItemId, int quantity) async {
    final db = await _dbHelper.database;
    await db.update(
      'cart_items',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [cartItemId],
    );
  }

  Future<void> removeItem(int cartItemId) async {
    final db = await _dbHelper.database;
    await db.delete('cart_items', where: 'id = ?', whereArgs: [cartItemId]);
  }

  Future<void> clearCart() async {
    final db = await _dbHelper.database;
    await db.delete('cart_items');
  }
}
