import 'package:uuid/uuid.dart';

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final int quantity;
  final int minQuantity;
  final String unit;

  Product({
    String? id,
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    required this.minQuantity,
    required this.unit,
  }) : id = id ?? const Uuid().v4();

  /// Check if product is in red zone (quantity <= minQuantity)
  bool get isRedZone => quantity <= minQuantity;

  /// Check if product is in amber zone (between minQuantity and minQuantity * 1.5)
  bool get isAmberZone =>
      quantity > minQuantity && quantity <= (minQuantity * 1.5).toInt();

  /// Copy constructor for creating modified copies
  Product copyWith({
    String? id,
    String? name,
    String? category,
    double? price,
    int? quantity,
    int? minQuantity,
    String? unit,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      minQuantity: minQuantity ?? this.minQuantity,
      unit: unit ?? this.unit,
    );
  }

  /// Convert Product to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'quantity': quantity,
      'minQuantity': minQuantity,
      'unit': unit,
    };
  }

  /// Create Product from JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: json['quantity'] as int,
      minQuantity: json['minQuantity'] as int,
      unit: json['unit'] as String,
    );
  }

  @override
  String toString() =>
      'Product(id: $id, name: $name, category: $category, price: $price, qty: $quantity, minQty: $minQuantity, unit: $unit)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          category == other.category &&
          price == other.price &&
          quantity == other.quantity &&
          minQuantity == other.minQuantity &&
          unit == other.unit;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      category.hashCode ^
      price.hashCode ^
      quantity.hashCode ^
      minQuantity.hashCode ^
      unit.hashCode;
}
