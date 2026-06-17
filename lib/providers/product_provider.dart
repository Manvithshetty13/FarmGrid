import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../services/firestore_service.dart';

class ProductProvider with ChangeNotifier {
  List<ProductModel> _products = [];
  List<ProductModel> _farmerProducts = [];
  List<CategoryModel> _categories = [];
  bool _isLoading = false;
  String? _error;
  String _selectedCategoryId = '';

  List<ProductModel> get products => _products;
  List<ProductModel> get farmerProducts => _farmerProducts;
  List<CategoryModel> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategoryId => _selectedCategoryId;

  // Load all available products
  void loadProducts() {
    FirestoreService.getProducts().listen((products) {
      _products = products;
      notifyListeners();
    });
  }

  // Load products by farmer
  void loadFarmerProducts(String farmerId) {
    FirestoreService.getProductsByFarmer(farmerId).listen((products) {
      _farmerProducts = products;
      notifyListeners();
    });
  }

  // Load products by category
  void loadProductsByCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    FirestoreService.getProductsByCategory(categoryId).listen((products) {
      _products = products;
      notifyListeners();
    });
  }

  // Load all categories
  void loadCategories() {
    FirestoreService.getCategories().listen((categories) {
      _categories = categories;
      notifyListeners();
    });
  }

  // Add new product
  Future<bool> addProduct(ProductModel product) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.addProduct(product);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Update product
  Future<bool> updateProduct(String productId, ProductModel product) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.updateProduct(productId, product);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Delete product
  Future<bool> deleteProduct(String productId) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.deleteProduct(productId);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Get product by ID
  Future<ProductModel?> getProduct(String productId) async {
    try {
      return await FirestoreService.getProduct(productId);
    } catch (e) {
      _error = e.toString();
      return null;
    }
  }

  // Search products by name
  List<ProductModel> searchProducts(String query) {
    if (query.isEmpty) return _products;
    
    return _products.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase()) ||
             product.description.toLowerCase().contains(query.toLowerCase()) ||
             product.tags.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Filter products by price range
  List<ProductModel> filterProductsByPrice(double minPrice, double maxPrice) {
    return _products.where((product) {
      return product.price >= minPrice && product.price <= maxPrice;
    }).toList();
  }

  // Filter products by location (within radius)
  List<ProductModel> filterProductsByLocation(double lat, double lng, double radiusKm) {
    return _products.where((product) {
      // This is a simplified distance calculation
      // In a real app, you'd use proper geospatial queries
      return true; // Placeholder - implement proper distance calculation
    }).toList();
  }

  // Get products by category name
  List<ProductModel> getProductsByCategoryName(String categoryName) {
    final category = _categories.firstWhere(
      (cat) => cat.name.toLowerCase() == categoryName.toLowerCase(),
      orElse: () => CategoryModel(
        categoryID: '',
        name: '',
        description: '',
        icon: '',
        createdAt: DateTime.now(),
      ),
    );

    if (category.categoryID.isEmpty) return [];

    return _products.where((product) => product.categoryID == category.categoryID).toList();
  }

  // Get featured products (recently added)
  List<ProductModel> getFeaturedProducts({int limit = 10}) {
    final sortedProducts = List<ProductModel>.from(_products);
    sortedProducts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedProducts.take(limit).toList();
  }

  // Clear selected category filter
  void clearCategoryFilter() {
    _selectedCategoryId = '';
    loadProducts();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
