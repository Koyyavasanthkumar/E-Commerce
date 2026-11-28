
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/order.dart';

class StorageService {
  static const String ordersKey = 'saved_orders';

  // Save orders to local storage
  static Future<void> saveOrders(List<Order> orders) async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedOrders = jsonEncode(
      orders.map((order) => order.toJson()).toList(),
    );

    await prefs.setString(ordersKey, encodedOrders);
  }

  // Load orders from local storage
  static Future<List<Order>> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();

    final String? savedData = prefs.getString(ordersKey);

    if (savedData == null) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(savedData);

    return decodedData.map((item) {
      return Order.fromJson(
        Map<String, dynamic>.from(item),
      );
    }).toList();
  }
}
