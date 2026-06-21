import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/supabase_service.dart';

class ProductProvider extends ChangeNotifier {
  final SupabaseService _remote = SupabaseService.instance;

  List<Product> _products = [];
  List<Product> get products => List.unmodifiable(_products);

  bool _loading = false;
  bool get loading => _loading;

  String _query = '';
  String _category = 'All';

  String get query => _query;
  String get category => _category;

  /// Load products from the cloud database.
  Future<void> load() async {
    _loading = true;
    notifyListeners();
    try {
      _products = await _remote.getProducts();
    } catch (_) {
      // keep whatever we already had
    }
    _loading = false;
    notifyListeners();
  }

  /// All categories present, plus an "All" option at the front.
  List<String> get categories {
    final set = _products.map((p) => p.category).toSet().toList()..sort();
    return ['All', ...set];
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  /// Products filtered by the active search query and category.
  List<Product> get filtered {
    return _products.where((p) {
      final matchesCategory = _category == 'All' || p.category == _category;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  Product? byId(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  // --------------------------- Admin CRUD ------------------------------------
  Future<void> addProduct(Product product) async {
    final created = await _remote.insertProduct(product);
    _products.add(created);
    notifyListeners();
  }

  Future<void> updateProduct(Product product) async {
    await _remote.updateProduct(product);
    final idx = _products.indexWhere((p) => p.id == product.id);
    if (idx != -1) {
      _products[idx] = product;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(String id) async {
    await _remote.deleteProduct(id);
    _products.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  /// Reduce stock after an order is placed.
  Future<void> reduceStock(Map<String, int> quantities) async {
    bool changed = false;
    for (final entry in quantities.entries) {
      final idx = _products.indexWhere((p) => p.id == entry.key);
      if (idx != -1) {
        final p = _products[idx];
        final newStock = (p.stock - entry.value).clamp(0, 1 << 31);
        _products[idx] = p.copyWith(stock: newStock);
        changed = true;
        // Persist new stock to the cloud (fire-and-forget per item).
        try {
          await _remote.setStock(p.id, newStock);
        } catch (_) {}
      }
    }
    if (changed) notifyListeners();
  }
}
