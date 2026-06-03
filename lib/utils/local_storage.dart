import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';

class LocalStorage {
  static const String _productsKey = 'products';

  /// Load all products from local storage
  static Future<List<Product>> loadProducts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_productsKey);

      if (jsonString == null) {
        return [];
      }

      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('Error loading products: $e');
      return [];
    }
  }

  /// Save all products to local storage
  static Future<bool> saveProducts(List<Product> products) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = products.map((product) => product.toJson()).toList();
      final jsonString = jsonEncode(jsonList);
      return await prefs.setString(_productsKey, jsonString);
    } catch (e) {
      debugPrint('Error saving products: $e');
      return false;
    }
  }

  /// Clear all products from local storage (for testing/reset)
  static Future<bool> clearProducts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_productsKey);
    } catch (e) {
      debugPrint('Error clearing products: $e');
      return false;
    }
  }
}
