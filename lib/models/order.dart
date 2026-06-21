/// A snapshot of a product at the moment an order was placed.
class OrderItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
  });

  double get subtotal => price * quantity;

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'productName': productName,
        'price': price,
        'quantity': quantity,
      };

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        productId: json['productId'] as String,
        productName: json['productName'] as String,
        price: (json['price'] as num).toDouble(),
        quantity: (json['quantity'] as num).toInt(),
      );
}

/// Order status lifecycle used across the app.
class OrderStatus {
  static const pending = 'Pending';
  static const confirmed = 'Confirmed';
  static const shipped = 'Shipped';
  static const delivered = 'Delivered';
  static const cancelled = 'Cancelled';

  static const all = [pending, confirmed, shipped, delivered, cancelled];
}

/// A customer order.
class AppOrder {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double total;
  final DateTime createdAt;
  final String status;
  final String shippingName;
  final String shippingAddress;
  final String phone;
  final String paymentMethod;

  AppOrder({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.createdAt,
    this.status = OrderStatus.pending,
    required this.shippingName,
    required this.shippingAddress,
    required this.phone,
    this.paymentMethod = 'Cash on Delivery',
  });

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  AppOrder copyWith({String? status}) => AppOrder(
        id: id,
        userId: userId,
        items: items,
        total: total,
        createdAt: createdAt,
        status: status ?? this.status,
        shippingName: shippingName,
        shippingAddress: shippingAddress,
        phone: phone,
        paymentMethod: paymentMethod,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'items': items.map((e) => e.toJson()).toList(),
        'total': total,
        'createdAt': createdAt.toIso8601String(),
        'status': status,
        'shippingName': shippingName,
        'shippingAddress': shippingAddress,
        'phone': phone,
        'paymentMethod': paymentMethod,
      };

  factory AppOrder.fromJson(Map<String, dynamic> json) => AppOrder(
        id: json['id'] as String,
        userId: json['userId'] as String,
        items: (json['items'] as List)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        total: (json['total'] as num).toDouble(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        status: (json['status'] as String?) ?? OrderStatus.pending,
        shippingName: (json['shippingName'] as String?) ?? '',
        shippingAddress: (json['shippingAddress'] as String?) ?? '',
        phone: (json['phone'] as String?) ?? '',
        paymentMethod: (json['paymentMethod'] as String?) ?? 'Cash on Delivery',
      );
}
