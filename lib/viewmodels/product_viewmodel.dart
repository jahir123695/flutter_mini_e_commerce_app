import 'package:flutter/material.dart';
import '../core/services/product_api_service.dart';
import '../models/product_model.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductApiService _api;

  ProductViewModel({ProductApiService? api}) : _api = api ?? ProductApiService();

  bool isLoading = false;
  String? error;

  List<ProductModel> products = [];
  ProductModel? productDetail;

  String _searchQuery = "";

  String get searchQuery => _searchQuery;

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  // filtered list
  List<ProductModel> get filteredProducts {
    if (_searchQuery.isEmpty) return products;

    return products
        .where((p) =>
        p.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  void clearSearch() {
    _searchQuery = "";
    notifyListeners();
  }

  Future<void> fetchAllProducts() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      products = await _api.getAllProducts();
      _searchQuery = "";
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductsByCategory(String category) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      products = await _api.getProductsByCategory(category);
      _searchQuery = "";
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductDetail(int id) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      productDetail = await _api.getProductDetail(id);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void clearDetail() {
    productDetail = null;
    notifyListeners();
  }
}
