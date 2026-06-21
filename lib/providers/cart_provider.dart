import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/local_store.dart';

class CartProvider extends ChangeNotifier {
  final LocalStore _store = LocalStore.instance;

  // Keyed by product id.
  final Map<String, CartItem> _items = {};
  String? _userId;

  Map<String, CartItem> get items => Map.unmodifiable(_items);
  List<CartItem> get itemList => _items.values.toList();

  int get totalQuantity =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.subtotal);

  bool get isEmpty => _items.isEmpty;

  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  /// Load the saved cart for the given user.
  void loadForUser(String? userId) {
    _items.clear();
    _userId = userId;
    if (userId == null) {
      notifyListeners();
      return;
    }
    final raw = _store.getCartRaw(userId);
    if (raw != null) {
      final list = jsonDecode(raw) as List;
      for (final e in list) {
        final item = CartItem.fromJson(e as Map<String, dynamic>);
        _items[item.product.id] = item;
      }
    }
    notifyListeners();
  }

  Future<void> _persist() async {
    if (_userId == null) return;
    final raw = jsonEncode(_items.values.map((e) => e.toJson()).toList());
    await _store.saveCartRaw(_userId!, raw);
  }

  void add(Product product, {int quantity = 1}) {
    final existing = _items[product.id];
    if (existing != null) {
      existing.quantity += quantity;
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    }
    _persist();
    notifyListeners();
  }

  void increment(String productId) {
    final item = _items[productId];
    if (item != null) {
      item.quantity++;
      _persist();
      notifyListeners();
    }
  }

  void decrement(String productId) {
    final item = _items[productId];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(productId);
    }
    _persist();
    notifyListeners();
  }

  void remove(String productId) {
    _items.remove(productId);
    _persist();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    if (_userId != null) {
      _store.clearCart(_userId!);
    }
    notifyListeners();
  }
}
