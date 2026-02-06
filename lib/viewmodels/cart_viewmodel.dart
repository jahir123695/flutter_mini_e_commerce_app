import 'package:flutter/material.dart';
import '../core/database/cart_dao.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartViewModel extends ChangeNotifier {
  final CartDao _dao = CartDao();

  bool isLoading = false;
  String? error;
  List<CartItemModel> items = [];

  Future<void> loadCart() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      items = await _dao.getCartItems();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(ProductModel p) async {
    await _dao.addOrIncrement(
      CartItemModel(
        productId: p.id,
        title: p.title,
        price: p.price,
        image: p.image,
        quantity: 1,
      ),
    );
    await loadCart();
  }

  Future<void> increment(int productId) async {
    final item = items.firstWhere((e) => e.productId == productId);
    await _dao.updateQuantity(productId, item.quantity + 1);
    await loadCart();
  }

  Future<void> decrement(int productId) async {
    final item = items.firstWhere((e) => e.productId == productId);
    await _dao.updateQuantity(productId, item.quantity - 1);
    await loadCart();
  }

  Future<void> remove(int productId) async {
    await _dao.remove(productId);
    await loadCart();
  }

  double get totalAmount {
    double total = 0;
    for (final i in items) {
      total += i.price * i.quantity;
    }
    return total;
  }
}
