import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shop_clean_api/features/shop/data/models/category.dart';
import 'package:shop_clean_api/features/shop/data/models/productmodel.dart';
// Make sure you created this file!

class ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSource(this.client);

  // 1. Get Categories (New)
  Future<List<CategoryModel>> getCategories() async {
    final response = await client.get(
      Uri.parse('https://api.escuelajs.co/api/v1/categories'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => CategoryModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Get Products (Updated to support Filtering)
  Future<List<ProductModel>> getAllProducts({int? categoryId}) async {
    // Logic: If we have an ID, use the filter endpoint. If null, get everything.
    final String url = categoryId != null
        ? 'https://api.escuelajs.co/api/v1/categories/$categoryId/products'
        : 'https://api.escuelajs.co/api/v1/products';

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
