import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'config/supabase_config.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'providers/product_provider.dart';
import 'services/local_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Connect to the Supabase cloud database.
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.publishableKey,
  );

  // Local storage for cart + session.
  await LocalStore.instance.init();

  // Set up providers and restore any saved session.
  final auth = AuthProvider();
  final products = ProductProvider();
  final orders = OrderProvider();
  final cart = CartProvider();

  await auth.loadSession();
  await products.load();
  await orders.load();
  cart.loadForUser(auth.currentUser?.id);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: auth),
        ChangeNotifierProvider.value(value: products),
        ChangeNotifierProvider.value(value: orders),
        ChangeNotifierProvider.value(value: cart),
      ],
      child: const ShenuApp(),
    ),
  );
}
