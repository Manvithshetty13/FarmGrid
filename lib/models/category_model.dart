import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  final String categoryID;
  final String name;
  final String description;
  final String icon;
  final DateTime createdAt;

  CategoryModel({
    required this.categoryID,
    required this.name,
    required this.description,
    required this.icon,
    required this.createdAt,
  });

  // Convert CategoryModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'categoryID': categoryID,
      'name': name,
      'description': description,
      'icon': icon,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create CategoryModel from Firestore document
  factory CategoryModel.fromMap(Map<String, dynamic> map, String categoryID) {
    return CategoryModel(
      categoryID: categoryID,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      icon: map['icon'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  // Create a copy of CategoryModel with updated fields
  CategoryModel copyWith({
    String? categoryID,
    String? name,
    String? description,
    String? icon,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      categoryID: categoryID ?? this.categoryID,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'CategoryModel(categoryID: $categoryID, name: $name, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategoryModel && other.categoryID == categoryID;
  }

  @override
  int get hashCode => categoryID.hashCode;
}
