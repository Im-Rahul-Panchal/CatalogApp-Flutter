import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:catalog_app/pages/home_page.dart';
import 'package:catalog_app/pages/login_page.dart';
import 'package:catalog_app/pages/profile_page.dart';
import 'package:catalog_app/pages/settings_page.dart';
import 'package:catalog_app/features/catalog/presentation/pages/catalog_list_page.dart';
import 'package:catalog_app/features/catalog/presentation/pages/product_detail_page.dart';
import 'package:catalog_app/features/cart/presentation/pages/view_cart_page.dart';
import 'package:catalog_app/features/cart/presentation/pages/checkout_page.dart';

/// Global router configuration using GoRouter
final GoRouter router = GoRouter(
  initialLocation: '/login',
  routes: [
    // Authentication
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    
    // Home
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    
    // Profile
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) => const ProfilePage(),
    ),
    
    // Settings
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
    
    // Catalog
    GoRoute(
      path: '/catalog/list',
      name: 'catalog-list',
      builder: (context, state) => const CatalogListPage(),
    ),
    GoRoute(
      path: '/catalog/detail/:id',
      name: 'catalog-detail',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ProductDetailPage(itemId: id);
      },
    ),
    
    // Cart
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) => const ViewCartPage(),
    ),
    GoRoute(
      path: '/checkout',
      name: 'checkout',
      builder: (context, state) => const CheckoutPage(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Page Not Found')),
    body: Center(child: Text('Error: ${state.error}')),
  ),
);
