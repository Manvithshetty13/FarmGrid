import 'package:flutter/foundation.dart';
import '../models/notification_model.dart';
import '../services/firestore_service.dart';

class NotificationProvider with ChangeNotifier {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;
  String? _error;

  List<NotificationModel> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get unreadCount => _notifications.where((notification) => !notification.read).length;

  // Load notifications for user
  void loadNotifications(String userId) {
    FirestoreService.getNotificationsByUser(userId).listen((notifications) {
      _notifications = notifications;
      notifyListeners();
    });
  }

  // Send notification
  Future<bool> sendNotification(NotificationModel notification) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.addNotification(notification);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Mark notification as read
  Future<bool> markAsRead(String notificationId) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.markNotificationAsRead(notificationId);

      // Update local state
      final index = _notifications.indexWhere(
        (notification) => notification.id == notificationId,
      );

      if (index != -1) {
        _notifications[index] = _notifications[index].markAsRead();
      }

      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Mark all notifications as read
  Future<bool> markAllAsRead() async {
    _setLoading(true);
    _clearError();

    try {
      final unreadNotifications = _notifications.where((n) => !n.read).toList();

      for (final notification in unreadNotifications) {
        await FirestoreService.markNotificationAsRead(notification.id);
      }

      // Update local state
      _notifications = _notifications.map((notification) => notification.markAsRead()).toList();

      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Get notifications by type
  List<NotificationModel> getNotificationsByType(String type) {
    return _notifications.where((notification) => notification.type == type).toList();
  }

  // Get unread notifications
  List<NotificationModel> getUnreadNotifications() {
    return _notifications.where((notification) => !notification.read).toList();
  }

  // Get recent notifications (last 7 days)
  List<NotificationModel> getRecentNotifications() {
    final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7));
    return _notifications.where((notification) =>
        notification.timestamp.isAfter(sevenDaysAgo)
    ).toList();
  }

  // Send order notification
  Future<bool> sendOrderNotification({
    required String userId,
    required String orderId,
    required String status,
  }) async {
    String title, message;

    switch (status) {
      case 'Processing':
        title = 'Order Confirmed';
        message = 'Your order #$orderId has been confirmed and is being processed.';
        break;
      case 'Shipped':
        title = 'Order Shipped';
        message = 'Your order #$orderId has been shipped and is on its way.';
        break;
      case 'Delivered':
        title = 'Order Delivered';
        message = 'Your order #$orderId has been delivered successfully.';
        break;
      case 'Cancelled':
        title = 'Order Cancelled';
        message = 'Your order #$orderId has been cancelled.';
        break;
      default:
        title = 'Order Update';
        message = 'Your order #$orderId status has been updated to $status.';
    }

    final notification = NotificationModel(
      id: '',
      userId: userId,
      title: title,
      message: message,
      orderId: orderId,
      type: 'order',
      read: false,
      timestamp: DateTime.now(),
    );

    return await sendNotification(notification);
  }

  // Send payment notification
  Future<bool> sendPaymentNotification({
    required String userId,
    required String orderId,
    required String amount,
    required String status,
  }) async {
    String title, message;

    switch (status) {
      case 'paid':
        title = 'Payment Successful';
        message = 'Payment of ₹$amount for order #$orderId has been processed successfully.';
        break;
      case 'failed':
        title = 'Payment Failed';
        message = 'Payment for order #$orderId failed. Please try again.';
        break;
      case 'refunded':
        title = 'Payment Refunded';
        message = 'Payment for order #$orderId has been refunded.';
        break;
      default:
        title = 'Payment Update';
        message = 'Payment status for order #$orderId has been updated to $status.';
    }

    final notification = NotificationModel(
      id: '',
      userId: userId,
      title: title,
      message: message,
      orderId: orderId,
      type: 'payment',
      read: false,
      timestamp: DateTime.now(),
    );

    return await sendNotification(notification);
  }

  // Send product notification
  Future<bool> sendProductNotification({
    required String userId,
    required String productName,
    required String action,
  }) async {
    String title, message;

    switch (action) {
      case 'added':
        title = 'New Product Available';
        message = 'A new product "$productName" is now available in your area.';
        break;
      case 'updated':
        title = 'Product Updated';
        message = 'The product "$productName" has been updated with new information.';
        break;
      case 'unavailable':
        title = 'Product Unavailable';
        message = 'The product "$productName" is currently unavailable.';
        break;
      default:
        title = 'Product Update';
        message = 'There has been an update regarding "$productName".';
    }

    final notification = NotificationModel(
      id: '',
      userId: userId,
      title: title,
      message: message,
      orderId: '',
      type: 'product',
      read: false,
      timestamp: DateTime.now(),
    );

    return await sendNotification(notification);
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
