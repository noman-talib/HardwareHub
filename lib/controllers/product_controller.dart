import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../utils/local_storage.dart';

class ProductController extends ChangeNotifier {
  List<Product> _products = [];

  /// Get all products
  List<Product> get allProducts => List.unmodifiable(_products);

  /// Get products in red zone (quantity <= minQuantity)
  List<Product> get redZoneProducts =>
      _products.where((p) => p.isRedZone).toList();

  /// Get total number of products (unique SKUs)
  int get totalProducts => _products.length;

  /// Get count of products in red zone
  int get redZoneCount => redZoneProducts.length;

  /// Get total inventory value (sum of price * quantity)
  double get totalInventoryValue =>
      _products.fold(0.0, (sum, p) => sum + (p.price * p.quantity));

  /// Load products from local storage on app start
  Future<void> loadProducts() async {
    _products = await LocalStorage.loadProducts();
    notifyListeners();
  }

  /// Initialize with sample products if storage is empty
  Future<void> initializeWithSampleProducts() async {
    final loadedProducts = await LocalStorage.loadProducts();

    if (loadedProducts.isEmpty) {
      _products = [
        Product(
          name: "3 inch Nails",
          category: "Fasteners",
          price: 120.0,
          quantity: 45,
          minQuantity: 20,
          unit: "kg",
        ),
        Product(
          name: "Electrical Wire 2.5mm",
          category: "Electrical",
          price: 850.0,
          quantity: 4,
          minQuantity: 10,
          unit: "meter",
        ),
        Product(
          name: "PVC Pipe 1 inch",
          category: "Plumbing",
          price: 300.0,
          quantity: 3,
          minQuantity: 15,
          unit: "pcs",
        ),
      ];

      await _saveProducts();
    } else {
      _products = loadedProducts;
    }

    notifyListeners();
  }

  /// Add a new product
  Future<void> addProduct(Product product) async {
    _products.add(product);
    await _saveProducts();
  }

  /// Update an existing product
  Future<void> updateProduct(Product updatedProduct) async {
    final index = _products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      _products[index] = updatedProduct;
      await _saveProducts();
    }
  }

  /// Delete a product by ID
  Future<void> deleteProduct(String id) async {
    _products.removeWhere((p) => p.id == id);
    await _saveProducts();
  }

  /// Adjust product quantity (increment/decrement)
  /// delta can be positive or negative
  /// quantity will not go below 0
  Future<void> adjustQuantity(String id, int delta) async {
    final index = _products.indexWhere((p) => p.id == id);
    if (index != -1) {
      final product = _products[index];
      final newQuantity = (product.quantity + delta).clamp(0, 999999);
      _products[index] = product.copyWith(quantity: newQuantity);
      await _saveProducts();
    }
  }

  /// Get a product by ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Filter products by search query (name or category)
  List<Product> searchProducts(String query) {
    if (query.isEmpty) {
      return _products;
    }

    final lowerQuery = query.toLowerCase();
    return _products
        .where((p) =>
            p.name.toLowerCase().contains(lowerQuery) ||
            p.category.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Save products to local storage
  Future<void> _saveProducts() async {
    await LocalStorage.saveProducts(_products);
    notifyListeners();
  }
}
