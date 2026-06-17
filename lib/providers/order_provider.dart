import 'package:flutter/foundation.dart';
import '../models/order_model.dart';
import '../services/firestore_service.dart';

class OrderProvider with ChangeNotifier {
  List<OrderModel> _buyerOrders = [];
  List<OrderModel> _farmerOrders = [];
  bool _isLoading = false;
  String? _error;

  List<OrderModel> get buyerOrders => _buyerOrders;
  List<OrderModel> get farmerOrders => _farmerOrders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load orders for buyer
  void loadBuyerOrders(String buyerId) {
    FirestoreService.getOrdersByBuyer(buyerId).listen((orders) {
      _buyerOrders = orders;
      notifyListeners();
    });
  }

  // Load orders for farmer
  void loadFarmerOrders(String farmerId) {
    FirestoreService.getOrdersByFarmer(farmerId).listen((orders) {
      _farmerOrders = orders;
      notifyListeners();
    });
  }

  // Create new order
  Future<bool> createOrder(OrderModel order) async {
    _setLoading(true);
    _clearError();

    try {
      await FirestoreService.addOrder(order);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Update order status
  Future<bool> updateOrderStatus(String orderId, String status) async {
    _setLoading(true);
    _clearError();

    try {
      // Find the order first
      final allOrders = [..._buyerOrders, ..._farmerOrders];
      final orderIndex = allOrders.indexWhere((order) => order.orderID == orderId);
      
      if (orderIndex == -1) {
        _error = 'Order not found';
        _setLoading(false);
        return false;
      }

      final order = allOrders[orderIndex];
      final updatedOrder = order.copyWith(
        orderStatus: status,
        updatedAt: DateTime.now(),
      );

      await FirestoreService.updateOrder(orderId, updatedOrder);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Update payment status
  Future<bool> updatePaymentStatus(String orderId, String paymentStatus) async {
    _setLoading(true);
    _clearError();

    try {
      // Find the order first
      final allOrders = [..._buyerOrders, ..._farmerOrders];
      final orderIndex = allOrders.indexWhere((order) => order.orderID == orderId);
      
      if (orderIndex == -1) {
        _error = 'Order not found';
        _setLoading(false);
        return false;
      }

      final order = allOrders[orderIndex];
      final updatedOrder = order.copyWith(
        paymentStatus: paymentStatus,
        updatedAt: DateTime.now(),
      );

      await FirestoreService.updateOrder(orderId, updatedOrder);
      _setLoading(false);
      return true;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  // Get order by ID
  OrderModel? getOrderById(String orderId) {
    final allOrders = [..._buyerOrders, ..._farmerOrders];
    try {
      return allOrders.firstWhere((order) => order.orderID == orderId);
    } catch (e) {
      return null;
    }
  }

  // Get orders by status
  List<OrderModel> getOrdersByStatus(String status) {
    final allOrders = [..._buyerOrders, ..._farmerOrders];
    return allOrders.where((order) => order.orderStatus == status).toList();
  }

  // Get orders by payment status
  List<OrderModel> getOrdersByPaymentStatus(String paymentStatus) {
    final allOrders = [..._buyerOrders, ..._farmerOrders];
    return allOrders.where((order) => order.paymentStatus == paymentStatus).toList();
  }

  // Get pending orders for farmer
  List<OrderModel> getPendingOrdersForFarmer(String farmerId) {
    return _farmerOrders.where((order) => 
      order.orderStatus == 'Processing' || order.orderStatus == 'Confirmed'
    ).toList();
  }

  // Get completed orders
  List<OrderModel> getCompletedOrders() {
    final allOrders = [..._buyerOrders, ..._farmerOrders];
    return allOrders.where((order) => order.orderStatus == 'Delivered').toList();
  }

  // Get total revenue for farmer
  double getTotalRevenueForFarmer(String farmerId) {
    return _farmerOrders
        .where((order) => order.paymentStatus == 'paid')
        .fold(0.0, (total, order) => total + order.totalAmount);
  }

  // Get monthly revenue for farmer
  double getMonthlyRevenueForFarmer(String farmerId, DateTime month) {
    return _farmerOrders
        .where((order) => 
          order.paymentStatus == 'paid' &&
          order.createdAt.year == month.year &&
          order.createdAt.month == month.month
        )
        .fold(0.0, (total, order) => total + order.totalAmount);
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
