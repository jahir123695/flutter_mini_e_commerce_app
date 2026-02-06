import 'package:sqflite/sqflite.dart';
import '../../models/cart_item_model.dart';
import 'app_database.dart';

class CartDao {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<List<CartItemModel>> getCartItems() async {
    final db = await _db;
    final res = await db.query('cart_items', orderBy: 'id DESC');
    return res.map((e) => CartItemModel.fromMap(e)).toList();
  }

  Future<void> addOrIncrement(CartItemModel item) async {
    final db = await _db;

    final existing = await db.query(
      'cart_items',
      where: 'productId = ?',
      whereArgs: [item.productId],
      limit: 1,
    );

    if (existing.isNotEmpty) {
      final oldQty = (existing.first['quantity'] as int?) ?? 1;
      await db.update(
        'cart_items',
        {'quantity': oldQty + 1},
        where: 'productId = ?',
        whereArgs: [item.productId],
      );
    } else {
      await db.insert(
        'cart_items',
        item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<void> updateQuantity(int productId, int qty) async {
    final db = await _db;
    if (qty <= 0) {
      await remove(productId);
      return;
    }
    await db.update(
      'cart_items',
      {'quantity': qty},
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  Future<void> remove(int productId) async {
    final db = await _db;
    await db.delete(
      'cart_items',
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  Future<void> clear() async {
    final db = await _db;
    await db.delete('cart_items');
  }
}
