import 'package:cloud_firestore/cloud_firestore.dart';

class CartModel {
  final String cartID;
  final String buyerID;
  final List<CartItem> items;
  final DateTime updatedAt;

  CartModel({
    required this.cartID,
    required this.buyerID,
    required this.items,
    required this.updatedAt,
  });

  // Convert CartModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'buyerID': buyerID,
      'items': items.map((item) => item.toMap()).toList(),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Create CartModel from Firestore document
  factory CartModel.fromMap(Map<String, dynamic> map, String cartID) {
    return CartModel(
      cartID: cartID,
      buyerID: map['buyerID'] ?? '',
      items: (map['items'] as List<dynamic>?)
          ?.map((item) => CartItem.fromMap(item))
          .toList() ?? [],
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Create a copy of CartModel with updated fields
  CartModel copyWith({
    String? cartID,
    String? buyerID,
    List<CartItem>? items,
    DateTime? updatedAt,
  }) {
    return CartModel(
      cartID: cartID ?? this.cartID,
      buyerID: buyerID ?? this.buyerID,
      items: items ?? this.items,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Calculate total amount
  double get totalAmount {
    return items.fold(0.0, (total, item) => total + item.totalPrice);
  }

  // Get total items count
  int get totalItems {
    return items.fold(0, (total, item) => total + item.quantity);
  }

  // Check if cart is empty
  bool get isEmpty => items.isEmpty;

  @override
  String toString() {
    return 'CartModel(cartID: $cartID, buyerID: $buyerID, items: ${items.length})';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartModel && other.cartID == cartID;
  }

  @override
  int get hashCode => cartID.hashCode;
}

class CartItem {
  final String productID;
  final String name;
  final double price;
  final int quantity;

  CartItem({
    required this.productID,
    required this.name,
    required this.price,
    required this.quantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'productID': productID,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productID: map['productID'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      quantity: map['quantity'] ?? 0,
    );
  }

  CartItem copyWith({
    String? productID,
    String? name,
    double? price,
    int? quantity,
  }) {
    return CartItem(
      productID: productID ?? this.productID,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  double get totalPrice => price * quantity;

  @override
  String toString() {
    return 'CartItem(productID: $productID, name: $name, price: $price, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItem && other.productID == productID;
  }

  @override
  int get hashCode => productID.hashCode;

  Null get unit => null;
}
