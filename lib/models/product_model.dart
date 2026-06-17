import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String productID;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String unit;
  final String farmerID;
  final String categoryID;
  final bool available;
  final String imageUrls;
  final String location;
  final String tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.productID,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.unit,
    required this.farmerID,
    required this.categoryID,
    required this.available,
    required this.imageUrls,
    required this.location,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert ProductModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'productID': productID,
      'name': name,
      'description': description,
      'Price': price,
      'Quantity': quantity,
      'unit': unit,
      'farmerID': farmerID,
      'categoryID': categoryID,
      'available': available,
      'imageUrls': imageUrls,
      'location': location,
      'tags': tags,
      'createdAt': Timestamp.fromDate(createdAt),
      'UpdatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  // Create ProductModel from Firestore document
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      productID: map['productID'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['Price'] ?? 0.0).toDouble(),
      quantity: map['Quantity'] ?? 0,
      unit: map['unit'] ?? '',
      farmerID: map['farmerID'] ?? '',
      categoryID: map['categoryID'] ?? '',
      available: map['available'] ?? false,
      imageUrls: map['imageUrls'] ?? '',
      location: map['location'] ?? '',
      tags: map['tags'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['UpdatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Create a copy of ProductModel with updated fields
  ProductModel copyWith({
    String? productID,
    String? name,
    String? description,
    double? price,
    int? quantity,
    String? unit,
    String? farmerID,
    String? categoryID,
    bool? available,
    String? imageUrls,
    String? location,
    String? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      productID: productID ?? this.productID,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      farmerID: farmerID ?? this.farmerID,
      categoryID: categoryID ?? this.categoryID,
      available: available ?? this.available,
      imageUrls: imageUrls ?? this.imageUrls,
      location: location ?? this.location,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Get list of image URLs from the string
  List<String> get imageUrlList {
    if (imageUrls.isEmpty) return [];
    return imageUrls.split(',').map((url) => url.trim()).toList();
  }

  // Set list of image URLs as a string
  static String imageUrlsToString(List<String> urls) {
    return urls.join(',');
  }

  @override
  String toString() {
    return 'ProductModel(productID: $productID, name: $name, price: $price, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductModel && other.productID == productID;
  }

  @override
  int get hashCode => productID.hashCode;
}
