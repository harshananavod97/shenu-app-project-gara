import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/local_store.dart';
import '../services/supabase_service.dart';

class AuthProvider extends ChangeNotifier {
  final LocalStore _local = LocalStore.instance;
  final SupabaseService _remote = SupabaseService.instance;

  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  Future<void> loadSession() async {
    final id = _local.getCurrentUserId();
    if (id == null) return;
    try {
      _currentUser = await _remote.getUserById(id);
    } catch (e) {
      debugPrint('[Auth] loadSession ERROR: $e');
      _currentUser = null;
    }
    notifyListeners();
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    String phone = '',
    String address = '',
  }) async {
    try {
      final existing = await _remote.findUserByEmail(email.trim());
      if (existing != null) {
        return 'An account with this email already exists.';
      }
      final user = await _remote.createUser(
        name: name.trim(),
        email: email.trim(),
        password: password,
        role: 'customer',
        phone: phone.trim(),
        address: address.trim(),
      );
      await _local.setCurrentUserId(user.id);
      _currentUser = user;
      notifyListeners();
      return null;
    } catch (e) {
      debugPrint('[Auth] register ERROR: $e');
      return 'REGISTER ERROR: $e';
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      final user = await _remote.findUserByEmail(email.trim());
      if (user == null) {
        return 'No account found for this email.';
      }
      if (user.password != password) {
        return 'Wrong password.';
      }
      await _local.setCurrentUserId(user.id);
      _currentUser = user;
      notifyListeners();
      return null;
    } catch (e) {
      debugPrint('[Auth] login ERROR: $e');
      return 'LOGIN ERROR: $e';
    }
  }

  Future<void> logout() async {
    await _local.setCurrentUserId(null);
    _currentUser = null;
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? address,
    String? password,
  }) async {
    if (_currentUser == null) return;
    final updated = _currentUser!.copyWith(
      name: name,
      phone: phone,
      address: address,
      password: password,
    );
    try {
      _currentUser = await _remote.updateUser(updated);
    } catch (e) {
      debugPrint('[Auth] updateProfile ERROR: $e');
      _currentUser = updated;
    }
    notifyListeners();
  }
}