import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:catalog_app/core/theme/theme.dart';
import 'package:catalog_app/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:catalog_app/features/catalog/presentation/providers/favorites_provider.dart';
import 'package:catalog_app/features/cart/presentation/providers/cart_provider.dart';
import 'package:catalog_app/shared/router/app_router.dart';

void main() {
  runApp(const MyApp());
}

/// Main App Widget - Sets up providers and routing
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Catalog Provider - Manages product list, search, and filters
        ChangeNotifierProvider(
          create: (context) => CatalogProvider()..loadProducts(),
        ),

        // Favorites Provider - Manages favorite items
        ChangeNotifierProvider(create: (context) => FavoritesProvider()),

        // Cart Provider - Manages shopping cart with persistence
        ChangeNotifierProvider(create: (context) => CartProvider()..loadCart()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Catalog App',
        themeMode: ThemeMode.system,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        routerConfig: router,
      ),
    );
  }
}
