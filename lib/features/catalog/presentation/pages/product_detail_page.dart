import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:catalog_app/features/catalog/data/models/item_model.dart';
import 'package:catalog_app/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:catalog_app/features/catalog/presentation/providers/favorites_provider.dart';
import 'package:catalog_app/features/cart/presentation/providers/cart_provider.dart';

/// ProductDetailPage - Display product details with add to cart functionality
class ProductDetailPage extends StatefulWidget {
  final String itemId;

  const ProductDetailPage({super.key, required this.itemId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Item?>(
      future: context.read<CatalogProvider>().getProductById(widget.itemId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(title: const Text('Product')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final item = snapshot.data!;
        final favorites = context.watch<FavoritesProvider>();

        return Scaffold(
          appBar: AppBar(
            title: Text(item.name),
            elevation: 0,
            actions: [
              IconButton(
                icon: Icon(
                  favorites.isFavorite(item.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: favorites.isFavorite(item.id) ? Colors.red : null,
                ),
                onPressed: () => favorites.toggleFavorite(item.id),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                _buildProductImage(item),

                // Product Details
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Price
                      _buildTitleAndPrice(context, item),
                      const SizedBox(height: 16),

                      // Category Badge
                      Chip(
                        label: Text(item.category.displayName),
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                      const SizedBox(height: 16),

                      // Color Info
                      _buildColorInfo(item),
                      const SizedBox(height: 24),

                      // Description
                      _buildDescription(context, item),
                      const SizedBox(height: 32),

                      // Quantity Selector
                      _buildQuantitySelector(),
                      const SizedBox(height: 24),

                      // Add to Cart Button
                      _buildAddToCartButton(context, item),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build product image with hero animation
  Widget _buildProductImage(Item item) {
    return Hero(
      tag: item.id,
      child: Container(
        width: double.infinity,
        height: 300,
        color: Colors.grey[100],
        child: item.image.startsWith("http")
            ? CachedNetworkImage(
                imageUrl: item.image,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.error, size: 50),
              )
            : Image.asset(
                item.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.error, size: 50),
              ),
      ),
    );
  }

  /// Build title and price section
  Widget _buildTitleAndPrice(BuildContext context, Item item) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            item.name,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '\$${item.price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.green.shade600,
          ),
        ),
      ],
    );
  }

  /// Build color info
  Widget _buildColorInfo(Item item) {
    return Row(
      children: [
        const Text('Color: ', style: TextStyle(fontWeight: FontWeight.w600)),
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey),
          ),
          child: Center(
            child: Text(
              item.color[0].toUpperCase(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(item.color),
      ],
    );
  }

  /// Build description section
  Widget _buildDescription(BuildContext context, Item item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          item.desc,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey[700],
            height: 1.5,
          ),
        ),
      ],
    );
  }

  /// Build quantity selector
  Widget _buildQuantitySelector() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
            icon: const Icon(Icons.remove),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '$_quantity',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _quantity++),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  /// Build add to cart button
  Widget _buildAddToCartButton(BuildContext context, Item item) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green.shade600,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.shopping_cart),
        label: const Text(
          'Add to Cart',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        onPressed: () {
          context.read<CartProvider>().addItem(item, quantity: _quantity);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${item.name} x$_quantity added to cart!'),
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: 'View Cart',
                onPressed: () => context.push('/cart'),
              ),
            ),
          );
        },
      ),
    );
  }
}
