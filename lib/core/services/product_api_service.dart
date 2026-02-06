import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/product_model.dart';

class ProductApiService {
  static const String baseUrl = "https://fakestoreapi.com";


  Future<List<ProductModel>> getAllProducts() async {
    final uri = Uri.parse("$baseUrl/products");

    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception("Failed to fetch products (status: ${res.statusCode})");
    }

    final decoded = jsonDecode(res.body);

    if (decoded is! List) {
      throw Exception("Invalid response format: expected a List");
    }

    return decoded
        .map<ProductModel>((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }


  Future<List<String>> getAllCategories() async {
    final uri = Uri.parse("$baseUrl/products/categories");
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception("Failed to fetch categories");
    }

    final data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) => e.toString()).toList();
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    final uri = Uri.parse("$baseUrl/products/category/$category");
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception("Failed to fetch products for category: $category");
    }

    final data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<ProductModel> getProductDetail(int id) async {
    final uri = Uri.parse("$baseUrl/products/$id");
    final res = await http.get(uri);

    if (res.statusCode != 200) {
      throw Exception("Failed to fetch product detail");
    }

    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return ProductModel.fromJson(data);
  }
}
