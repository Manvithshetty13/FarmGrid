import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String orderID;
  final String buyerID;
  final String farmerID;
  final double totalAmount;
  final String orderStatus; // "Processing", "Confirmed", "Shipped", "Delivered", "Cancelled"
  final String paymentStatus; // "pending", "paid", "failed", "refunded"
  final String deliveryAddress;
  final List<OrderProduct> products;
  final DateTime createdAt;
  final DateTime updatedAt;

  OrderModel({
    required this.orderID,
    required this.buyerID,
    required this.farmerID,
    required this.totalAmount,
    required this.orderStatus,
    required this.paymentStatus,
    required this.deliveryAddress,
    required this.products,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert OrderModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'OrderID': orderID,
      'buyerID': buyerID,
      'farmerID': farmerID,
      'TotalAmount': totalAmount,
      'OrderStatus': orderStatus,
      'PaymentStatus': paymentStatus,
      'DeliveryAddress': deliveryAddress,
      'products': products.map((product) => product.toMap()).toList(),
      'CreatedAt': Timestamp.fromDate(createdAt),
      'UpdatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Create OrderModel from Firestore document
  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderID: map['OrderID'] ?? '',
      buyerID: map['buyerID'] ?? '',
      farmerID: map['farmerID'] ?? '',
      totalAmount: (map['TotalAmount'] ?? 0.0).toDouble(),
      orderStatus: map['OrderStatus'] ?? 'Processing',
      paymentStatus: map['PaymentStatus'] ?? 'pending',
      deliveryAddress: map['DeliveryAddress'] ?? '',
      products: (map['products'] as List<dynamic>?)
          ?.map((product) => OrderProduct.fromMap(product))
          .toList() ?? [],
      createdAt: (map['CreatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['UpdatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Create a copy of OrderModel with updated fields
  OrderModel copyWith({
    String? orderID,
    String? buyerID,
    String? farmerID,
    double? totalAmount,
    String? orderStatus,
    String? paymentStatus,
    String? deliveryAddress,
    List<OrderProduct>? products,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      orderID: orderID ?? this.orderID,
      buyerID: buyerID ?? this.buyerID,
      farmerID: farmerID ?? this.farmerID,
      totalAmount: totalAmount ?? this.totalAmount,
      orderStatus: orderStatus ?? this.orderStatus,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      products: products ?? this.products,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'OrderModel(orderID: $orderID, buyerID: $buyerID, farmerID: $farmerID, totalAmount: $totalAmount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OrderModel && other.orderID == orderID;
  }

  @override
  int get hashCode => orderID.hashCode;
}

class OrderProduct {
  final String name;
  final double price;
  final int quantity;
  final String unit;
  final String productID;

  OrderProduct({
    required this.name,
    required this.price,
    required this.quantity,
    required this.unit,
    required this.productID,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'quantity': quantity,
      'unit': unit,
      'productID': productID,
    };
  }

  factory OrderProduct.fromMap(Map<String, dynamic> map) {
    return OrderProduct(
      name: map['name'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      quantity: map['quantity'] ?? 0,
      unit: map['unit'] ?? '',
      productID: map['productID'] ?? '',
    );
  }

  OrderProduct copyWith({
    String? name,
    double? price,
    int? quantity,
    String? unit,
    String? productID,
  }) {
    return OrderProduct(
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      productID: productID ?? this.productID,
    );
  }

  double get totalPrice => price * quantity;

  @override
  String toString() {
    return 'OrderProduct(name: $name, price: $price, quantity: $quantity, unit: $unit)';
  }
}
