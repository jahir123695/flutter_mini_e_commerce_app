import 'package:flutter/material.dart';
import '../core/services/product_api_service.dart';

class CategoryViewModel extends ChangeNotifier {
  final ProductApiService _api;

  CategoryViewModel({ProductApiService? api}) : _api = api ?? ProductApiService();

  bool isLoading = false;
  String? error;
  List<String> categories = [];

  Future<void> fetchCategories() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      categories = await _api.getAllCategories();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
