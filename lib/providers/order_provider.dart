
import 'package:flutter/material.dart';

import '../models/order.dart';
import '../services/storage_service.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  OrderProvider() {
    loadOrders();
  }

  // Load saved orders
  Future<void> loadOrders() async {
    final savedOrders = await StorageService.loadOrders();

    _orders
      ..clear()
      ..addAll(savedOrders);

    notifyListeners();
  }

  // Place a new order
  void placeOrder({
    required Map<int, int> items,
    required double totalAmount,
    required String paymentMethod,
  }) {
    final order = Order(
      orderId: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      items: Map<int, int>.from(items),
      totalAmount: totalAmount,
      paymentMethod: paymentMethod,
      status: 'Placed',
      orderDate: DateTime.now(),
    );

    _orders.insert(0, order);

    // Save updated orders
    StorageService.saveOrders(_orders);

    notifyListeners();
  }
}
