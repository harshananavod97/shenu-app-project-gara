import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/order.dart';
import '../models/product.dart';
import '../models/user.dart';

/// All communication with the Supabase cloud database happens here.
///
/// The whole app talks to this class for users, products and orders, so the
/// backend is isolated in one place. (Cart + session stay on-device — see
/// LocalStore.)
class SupabaseService {
  SupabaseService._();
  static final SupabaseService instance = SupabaseService._();

  SupabaseClient get _db => Supabase.instance.client;

  // ===========================================================================
  // Users
  // ===========================================================================
  Future<AppUser?> findUserByEmail(String email) async {
    final rows = await _db
        .from('users')
        .select()
        .ilike('email', email.trim())
        .limit(1);
    if (rows.isEmpty) return null;
    return _userFromRow(rows.first);
  }

  Future<AppUser?> getUserById(String id) async {
    final rows = await _db.from('users').select().eq('id', id).limit(1);
    if (rows.isEmpty) return null;
    return _userFromRow(rows.first);
  }

  Future<AppUser> createUser({
    required String name,
    required String email,
    required String password,
    String role = 'customer',
    String phone = '',
    String address = '',
  }) async {
    final row = await _db
        .from('users')
        .insert({
          'name': name,
          'email': email,
          'password': password,
          'role': role,
          'phone': phone,
          'address': address,
        })
        .select()
        .single();
    return _userFromRow(row);
  }

  Future<AppUser> updateUser(AppUser user) async {
    final row = await _db
        .from('users')
        .update({
          'name': user.name,
          'phone': user.phone,
          'address': user.address,
          'password': user.password,
        })
        .eq('id', user.id)
        .select()
        .single();
    return _userFromRow(row);
  }

  // ===========================================================================
  // Products
  // ===========================================================================
  Future<List<Product>> getProducts() async {
    final rows = await _db.from('products').select().order('name');
    return rows.map(_productFromRow).toList();
  }

  Future<Product> insertProduct(Product p) async {
    final row = await _db
        .from('products')
        .insert(_productToRow(p))
        .select()
        .single();
    return _productFromRow(row);
  }

  Future<void> updateProduct(Product p) async {
    await _db.from('products').update(_productToRow(p)).eq('id', p.id);
  }

  Future<void> deleteProduct(String id) async {
    await _db.from('products').delete().eq('id', id);
  }

  Future<void> setStock(String id, int stock) async {
    await _db.from('products').update({'stock': stock}).eq('id', id);
  }

  // ===========================================================================
  // Orders
  // ===========================================================================
  Future<List<AppOrder>> getOrders() async {
    final rows =
        await _db.from('orders').select().order('created_at', ascending: false);
    return rows.map(_orderFromRow).toList();
  }

  Future<AppOrder> insertOrder({
    required String userId,
    required List<OrderItem> items,
    required double total,
    required String shippingName,
    required String shippingAddress,
    required String phone,
    required String paymentMethod,
  }) async {
    final row = await _db
        .from('orders')
        .insert({
          'user_id': userId,
          'items': items.map((e) => e.toJson()).toList(),
          'total': total,
          'status': OrderStatus.pending,
          'shipping_name': shippingName,
          'shipping_address': shippingAddress,
          'phone': phone,
          'payment_method': paymentMethod,
        })
        .select()
        .single();
    return _orderFromRow(row);
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _db.from('orders').update({'status': status}).eq('id', orderId);
  }

  // ===========================================================================
  // Row <-> model mappers
  // ===========================================================================
  AppUser _userFromRow(Map<String, dynamic> r) => AppUser(
        id: r['id'] as String,
        name: (r['name'] as String?) ?? '',
        email: (r['email'] as String?) ?? '',
        password: (r['password'] as String?) ?? '',
        role: (r['role'] as String?) ?? 'customer',
        phone: (r['phone'] as String?) ?? '',
        address: (r['address'] as String?) ?? '',
      );

  Product _productFromRow(Map<String, dynamic> r) => Product(
        id: r['id'] as String,
        name: (r['name'] as String?) ?? '',
        brand: (r['brand'] as String?) ?? '',
        category: (r['category'] as String?) ?? '',
        price: ((r['price'] as num?) ?? 0).toDouble(),
        description: (r['description'] as String?) ?? '',
        imageUrl: (r['image_url'] as String?) ?? '',
        stock: ((r['stock'] as num?) ?? 0).toInt(),
        rating: ((r['rating'] as num?) ?? 0).toDouble(),
      );

  Map<String, dynamic> _productToRow(Product p) => {
        'name': p.name,
        'brand': p.brand,
        'category': p.category,
        'price': p.price,
        'description': p.description,
        'image_url': p.imageUrl,
        'stock': p.stock,
        'rating': p.rating,
      };

  AppOrder _orderFromRow(Map<String, dynamic> r) => AppOrder(
        id: r['id'] as String,
        userId: (r['user_id'] as String?) ?? '',
        items: ((r['items'] as List?) ?? [])
            .map((e) => OrderItem.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
        total: ((r['total'] as num?) ?? 0).toDouble(),
        createdAt:
            DateTime.tryParse(r['created_at']?.toString() ?? '') ?? DateTime.now(),
        status: (r['status'] as String?) ?? OrderStatus.pending,
        shippingName: (r['shipping_name'] as String?) ?? '',
        shippingAddress: (r['shipping_address'] as String?) ?? '',
        phone: (r['phone'] as String?) ?? '',
        paymentMethod: (r['payment_method'] as String?) ?? 'Cash on Delivery',
      );
}
