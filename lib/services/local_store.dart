import 'package:shared_preferences/shared_preferences.dart';

/// On-device storage for the things that stay local: the shopping cart and
/// the current session (which user is logged in).
///
/// Users, products and orders now live in the cloud — see SupabaseService.
class LocalStore {
  LocalStore._();
  static final LocalStore instance = LocalStore._();

  static const _kCurrentUser = 'current_user_id';

  late SharedPreferences _prefs;

  /// Must be called once at app start (in main()).
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ---------------------------------------------------------------------------
  // Current session
  // ---------------------------------------------------------------------------
  String? getCurrentUserId() => _prefs.getString(_kCurrentUser);

  Future<void> setCurrentUserId(String? id) async {
    if (id == null) {
      await _prefs.remove(_kCurrentUser);
    } else {
      await _prefs.setString(_kCurrentUser, id);
    }
  }

  // ---------------------------------------------------------------------------
  // Cart (persisted per user)
  // ---------------------------------------------------------------------------
  String _cartKey(String userId) => 'cart_$userId';

  String? getCartRaw(String userId) => _prefs.getString(_cartKey(userId));

  Future<void> saveCartRaw(String userId, String raw) async {
    await _prefs.setString(_cartKey(userId), raw);
  }

  Future<void> clearCart(String userId) async {
    await _prefs.remove(_cartKey(userId));
  }
}
