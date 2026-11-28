
class Order {
  final String orderId;
  final Map<int, int> items;
  final double totalAmount;
  final String paymentMethod;
  final String status;
  final DateTime orderDate;

  Order({
    required this.orderId,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    required this.status,
    required this.orderDate,
  });

  // Convert Order object into JSON
  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'items': items.map(
        (key, value) => MapEntry(key.toString(), value),
      ),
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
    };
  }

  // Convert JSON into Order object
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId'],
      items: (json['items'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          int.parse(key),
          (value as num).toInt(),
        ),
      ),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'],
      status: json['status'],
      orderDate: DateTime.parse(json['orderDate']),
    );
  }
}
