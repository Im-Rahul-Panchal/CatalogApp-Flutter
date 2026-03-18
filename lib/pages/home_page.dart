import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:catalog_app/features/catalog/presentation/pages/catalog_list_page.dart';
import 'package:catalog_app/features/cart/presentation/providers/cart_provider.dart';
import 'package:catalog_app/shared/widgets/drawer.dart';

/// HomePage - Main landing page with catalog and navigation
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog App'),
        elevation: 0,
        centerTitle: false,
        actions: [
          // Search Button
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/catalog/list'),
            tooltip: 'Search Products',
          ),
          
          // Cart Button with Badge
          Consumer<CartProvider>(
            builder: (context, cart, child) => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () => context.push('/cart'),
                  tooltip: 'View Cart',
                ),
                if (cart.totalQuantity > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red.shade600,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${cart.totalQuantity}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: const MyDrawer(),
      body: const CatalogListPage(),
    );
  }
}
