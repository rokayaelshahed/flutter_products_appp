import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:products/models/product.dart';

class ApiService {
  final String baseUrl = 'https://dummyjson.com/products';

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    try {
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List productJson = data['products'];
        return productJson.map((json) => Product.fromJson(json)).toList();
      }
    } catch (e) {
      return Future.error(e);
    }
    throw Exception('Failed to load products');
  }

  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/search?q=$query'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List productJson = data['products'];
        return productJson.map((json) => Product.fromJson(json)).toList();
      }
    } catch (e) {
      return Future.error(e);
    }
    throw Exception('Failed to load products');
  }
}
