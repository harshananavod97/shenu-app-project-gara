import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/order.dart';
import '../services/supabase_service.dart';

class OrderProvider extends ChangeNotifier {
  final SupabaseService _remote = SupabaseService.instance;

  List<AppOrder> _orders = [];
  List<AppOrder> get orders => List.unmodifiable(_orders);

  bool _loading = false;
  bool get loading => _loading;

  /// Load all orders from the cloud database.
  Future<void> load() async {
    _loading = true;
    notifyListeners();
    try {
      _orders = await _remote.getOrders();
      _orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      // keep existing
    }
    _loading = false;
    notifyListeners();
  }

  List<AppOrder> ordersForUser(String userId) =>
      _orders.where((o) => o.userId == userId).toList();

  /// Create a new order from the cart and return it.
  Future<AppOrder> placeOrder({
    required String userId,
    required List<CartItem> cartItems,
    required double total,
    required String shippingName,
    required String shippingAddress,
    required String phone,
    required String paymentMethod,
  }) async {
    final order = await _remote.insertOrder(
      userId: userId,
      items: cartItems
          .map((c) => OrderItem(
                productId: c.product.id,
                productName: c.product.name,
                price: c.product.price,
                quantity: c.quantity,
              ))
          .toList(),
      total: total,
      shippingName: shippingName,
      shippingAddress: shippingAddress,
      phone: phone,
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, order);
    notifyListeners();
    return order;
  }

  Future<void> updateStatus(String orderId, String status) async {
    await _remote.updateOrderStatus(orderId, status);
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx != -1) {
      _orders[idx] = _orders[idx].copyWith(status: status);
      notifyListeners();
    }
  }

  double get totalRevenue => _orders
      .where((o) => o.status != OrderStatus.cancelled)
      .fold(0.0, (sum, o) => sum + o.total);
}
