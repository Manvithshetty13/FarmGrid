import 'dart:io';
import '../models/product_model.dart';
import '../models/order_model.dart';
import '../models/cart_model.dart';
import '../models/notification_model.dart';
import '../models/category_model.dart';
import 'firebase_service.dart';

class FirestoreService {
  // Product operations
  static Future<String> addProduct(ProductModel product) async {
    try {
      final docRef = await FirebaseService.productsCollection.add(product.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  static Future<void> updateProduct(String productId, ProductModel product) async {
    try {
      await FirebaseService.productsCollection.doc(productId).update(product.toMap());
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  static Future<void> deleteProduct(String productId) async {
    try {
      await FirebaseService.productsCollection.doc(productId).delete();
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  static Future<ProductModel?> getProduct(String productId) async {
    try {
      final doc = await FirebaseService.productsCollection.doc(productId).get();
      if (doc.exists) {
        return ProductModel.fromMap(doc.data() as Map<String , dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get product: $e');
    }
  }

  static Stream<List<ProductModel>> getProducts() {
    return FirebaseService.productsCollection
        .where('available', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data() as Map<String , dynamic>))
            .toList());
  }

  static Stream<List<ProductModel>> getProductsByFarmer(String farmerId) {
    return FirebaseService.productsCollection
        .where('farmerID', isEqualTo: farmerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data() as Map<String , dynamic>))
            .toList());
  }

  static Stream<List<ProductModel>> getProductsByCategory(String categoryId) {
    return FirebaseService.productsCollection
        .where('categoryID', isEqualTo: categoryId)
        .where('available', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromMap(doc.data() as Map<String , dynamic>))
            .toList());
  }

  // Order operations
  static Future<String> addOrder(OrderModel order) async {
    try {
      final docRef = await FirebaseService.ordersCollection.add(order.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add order: $e');
    }
  }

  static Future<void> updateOrder(String orderId, OrderModel order) async {
    try {
      await FirebaseService.ordersCollection.doc(orderId).update(order.toMap());
    } catch (e) {
      throw Exception('Failed to update order: $e');
    }
  }

  static Stream<List<OrderModel>> getOrdersByBuyer(String buyerId) {
    return FirebaseService.ordersCollection
        .where('buyerID', isEqualTo: buyerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data() as Map<String , dynamic>))
            .toList());
  }

  static Stream<List<OrderModel>> getOrdersByFarmer(String farmerId) {
    return FirebaseService.ordersCollection
        .where('farmerID', isEqualTo: farmerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromMap(doc.data() as Map<String , dynamic>))
            .toList());
  }

  // Cart operations
  static Future<String> addToCart(CartModel cart) async {
    try {
      final docRef = await FirebaseService.cartsCollection.add(cart.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add to cart: $e');
    }
  }

  static Future<void> updateCart(String cartId, CartModel cart) async {
    try {
      await FirebaseService.cartsCollection.doc(cartId).update(cart.toMap());
    } catch (e) {
      throw Exception('Failed to update cart: $e');
    }
  }

  static Future<void> deleteCart(String cartId) async {
    try {
      await FirebaseService.cartsCollection.doc(cartId).delete();
    } catch (e) {
      throw Exception('Failed to delete cart: $e');
    }
  }

  static Stream<List<CartModel>> getCartByBuyer(String buyerId) {
    return FirebaseService.cartsCollection
        .where('buyerID', isEqualTo: buyerId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CartModel.fromMap(doc.data() as Map<String , dynamic>, doc.id))
            .toList());
  }

  // Notification operations
  static Future<String> addNotification(NotificationModel notification) async {
    try {
      final docRef = await FirebaseService.notificationsCollection.add(notification.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add notification: $e');
    }
  }

  static Future<void> markNotificationAsRead(String notificationId) async {
    try {
      await FirebaseService.notificationsCollection.doc(notificationId).update({
        'read': true,
      });
    } catch (e) {
      throw Exception('Failed to mark notification as read: $e');
    }
  }

  static Stream<List<NotificationModel>> getNotificationsByUser(String userId) {
    return FirebaseService.notificationsCollection
        .where('userID', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => NotificationModel.fromMap(doc.data() as Map<String , dynamic>, doc.id))
            .toList());
  }

  // Category operations
  static Future<String> addCategory(CategoryModel category) async {
    try {
      final docRef = await FirebaseService.categoriesCollection.add(category.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add category: $e');
    }
  }

  static Stream<List<CategoryModel>> getCategories() {
    return FirebaseService.categoriesCollection
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CategoryModel.fromMap(doc.data() as Map<String , dynamic>, doc.id))
            .toList());
  }

  // Image upload operations
  static Future<String> uploadImage(File imageFile, String path) async {
    try {
      final ref = FirebaseService.storage.ref().child(path);
      final uploadTask = ref.putFile(imageFile);
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  static Future<void> deleteImage(String imageUrl) async {
    try {
      final ref = FirebaseService.storage.refFromURL(imageUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete image: $e');
    }
  }
}
