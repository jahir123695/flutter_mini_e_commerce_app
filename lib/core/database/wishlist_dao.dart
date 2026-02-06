import 'package:sqflite/sqflite.dart';
import '../../models/wishlist_item_model.dart';
import 'app_database.dart';

class WishlistDao {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<List<WishlistItemModel>> getWishlist() async {
    final db = await _db;
    final res = await db.query('wishlist_items', orderBy: 'id DESC');
    return res.map((e) => WishlistItemModel.fromMap(e)).toList();
  }

  Future<bool> isWishlisted(int productId) async {
    final db = await _db;
    final res = await db.query(
      'wishlist_items',
      where: 'productId = ?',
      whereArgs: [productId],
      limit: 1,
    );
    return res.isNotEmpty;
  }

  Future<void> toggle(WishlistItemModel item) async {
    final db = await _db;

    final exists = await isWishlisted(item.productId);
    if (exists) {
      await db.delete(
        'wishlist_items',
        where: 'productId = ?',
        whereArgs: [item.productId],
      );
    } else {
      await db.insert(
        'wishlist_items',
        item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<void> remove(int productId) async {
    final db = await _db;
    await db.delete('wishlist_items', where: 'productId = ?', whereArgs: [productId]);
  }
}
