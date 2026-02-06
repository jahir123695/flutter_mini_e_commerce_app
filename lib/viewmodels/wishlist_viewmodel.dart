import 'package:flutter/material.dart';
import '../core/database/wishlist_dao.dart';
import '../models/product_model.dart';
import '../models/wishlist_item_model.dart';

class WishlistViewModel extends ChangeNotifier {
  final WishlistDao _dao = WishlistDao();

  bool isLoading = false;
  String? error;
  List<WishlistItemModel> items = [];

  Future<void> loadWishlist() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      items = await _dao.getWishlist();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggle(ProductModel p) async {
    await _dao.toggle(
      WishlistItemModel(
        productId: p.id,
        title: p.title,
        price: p.price,
        image: p.image,
      ),
    );
    await loadWishlist();
  }

  Future<void> remove(int productId) async {
    await _dao.remove(productId);
    await loadWishlist();
  }

  bool isInWishlist(int productId) {
    return items.any((e) => e.productId == productId);
  }
}
