import 'package:flutter/foundation.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';

class CartProvider with ChangeNotifier {
  CartModel? _cart;
  bool _isLoading = false;
  String? _error;

  CartModel? get cart => _cart;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<CartItem> get items => _cart?.items ?? [];
  double get totalAmount => _cart?.totalAmount ?? 0.0;
  int get totalItems => _cart?.totalItems ?? 0;
  bool get isEmpty => _cart?.isEmpty ?? true;

  // Load cart for a specific buyer
  void loadCart(String buyerId) {
    FirestoreService.getCartByBuyer(buyerId).listen((carts) {
      if (carts.isNotEmpty) {
        _cart = carts.first;
      } else {
        _cart = null;
      }
      notifyListeners();
    });
  }

  // Add item to cart
  Future<bool> addToCart(String buyerId, ProductModel product, int quantity) async {
    _setLoading(true);
    _clearError();

    try {
      final cartItem = CartItem(
        productID: product.productID,
        name: product.name,
        price: product.price,
        quantity: quantity,
      );

      if (_cart == null) {
        // Create new cart
        final newCart = CartModel(
          cartID: '',
          buyerID: buyerId,
          items: [cartItem],
          updatedAt: DateTime.now(),
        );
        await FirestoreService.addToCart(newCart);
      } else {
        // Update existing cart
        final existingItemIndex = _cart!.items.indexWhere(
          (item) => item.productID == product.productID,
        );

        List<CartItem> updatedItems = List.from(_cart!.items);

        if (existingItemIndex != -1) {
          // Update existing item quantity
          final existingItem = updatedItems[existingItemIndex];
          updatedItems[existingItemIndex] = existingItem.copyWith(
            quantity: existingItem.quantity + quantity,
          );
        } else {
          // Add new item
          updatedItems.add(cartItem);
        }

        final updatedCart = _cart!.copyWith(
          items: updatedItems,
          updatedAt: DateTime.now(),
        );

        await FirestoreService.updateCart(_cart!.cartID, updatedCart);
      }

      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Update item quantity in cart
  Future<bool> updateItemQuantity(String productId, int quantity) async {
    if (_cart == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final itemIndex = _cart!.items.indexWhere(
        (item) => item.productID == productId,
      );

      if (itemIndex == -1) {
        _error = 'Item not found in cart';
        _setLoading(false);
        return false;
      }

      List<CartItem> updatedItems = List.from(_cart!.items);

      if (quantity <= 0) {
        // Remove item if quantity is 0 or negative
        updatedItems.removeAt(itemIndex);
      } else {
        // Update quantity
        updatedItems[itemIndex] = updatedItems[itemIndex].copyWith(quantity: quantity);
      }

      final updatedCart = _cart!.copyWith(
        items: updatedItems,
        updatedAt: DateTime.now(),
      );

      await FirestoreService.updateCart(_cart!.cartID, updatedCart);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Remove item from cart
  Future<bool> removeFromCart(String productId) async {
    if (_cart == null) return false;

    _setLoading(true);
    _clearError();

    try {
      final updatedItems = _cart!.items.where(
        (item) => item.productID != productId,
      ).toList();

      final updatedCart = _cart!.copyWith(
        items: updatedItems,
        updatedAt: DateTime.now(),
      );

      await FirestoreService.updateCart(_cart!.cartID, updatedCart);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Clear entire cart
  Future<bool> clearCart() async {
    if (_cart == null) return false;

    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.deleteCart(_cart!.cartID);
      _cart = null;
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Check if product is in cart
  bool isProductInCart(String productId) {
    if (_cart == null) return false;
    return _cart!.items.any((item) => item.productID == productId);
  }

  // Get quantity of product in cart
  int getProductQuantity(String productId) {
    if (_cart == null) return 0;
    final item = _cart!.items.firstWhere(
      (item) => item.productID == productId,
      orElse: () => CartItem(
        productID: '',
        name: '',
        price: 0.0,
        quantity: 0,
      ),
    );
    return item.quantity;
  }

  // Get cart item by product ID
  CartItem? getCartItem(String productId) {
    if (_cart == null) return null;
    try {
      return _cart!.items.firstWhere(
        (item) => item.productID == productId,
      );
    } catch (e) {
      return null;
    }
  }

  // Calculate total for specific items
  double calculateTotalForItems(List<String> productIds) {
    if (_cart == null) return 0.0;
    
    return _cart!.items
        .where((item) => productIds.contains(item.productID))
        .fold(0.0, (total, item) => total + item.totalPrice);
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
