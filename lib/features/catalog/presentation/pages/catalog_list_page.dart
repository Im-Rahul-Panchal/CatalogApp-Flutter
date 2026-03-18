import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:catalog_app/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:catalog_app/features/catalog/presentation/providers/favorites_provider.dart';
import 'package:catalog_app/features/catalog/data/models/item_model.dart';

/// CatalogListPage - Display products with search, filter, and sort functionality
class CatalogListPage extends StatefulWidget {
  const CatalogListPage({super.key});

  @override
  State<CatalogListPage> createState() => _CatalogListPageState();
}

class _CatalogListPageState extends State<CatalogListPage> {
  final _searchController = TextEditingController();
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CatalogProvider>().loadProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Catalog'),
      //   elevation: 0,
      //   centerTitle: false,
      // ),
      body: Column(
        children: [
          // Search Bar
          _buildSearchBar(context),

          // Active Filters Display
          Consumer<CatalogProvider>(
            builder: (context, catalog, _) =>
                _buildActiveFilters(context, catalog),
          ),

          // Products Grid
          Expanded(
            child: Consumer<CatalogProvider>(
              builder: (context, catalog, child) {
                if (catalog.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (catalog.products.isEmpty) {
                  return _buildEmptyState(context);
                }

                return _buildProductsGrid(context, catalog);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Build search bar with filter toggle
  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<CatalogProvider>().updateSearch('');
                          setState(() {});
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                context.read<CatalogProvider>().updateSearch(value);
                setState(() {});
              },
            ),
          ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.tune,
                color: _showFilters ? Colors.blue : Colors.grey,
              ),
              onPressed: () {
                setState(() => _showFilters = !_showFilters);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Build active filters display
  Widget _buildActiveFilters(BuildContext context, CatalogProvider catalog) {
    if (!_showFilters) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Filter
          Text('Category', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(
                  context,
                  'All',
                  catalog.selectedCategory == null,
                  () {
                    catalog.updateCategory(null);
                    setState(() {});
                  },
                ),
                ...CatalogCategory.values.map(
                  (cat) => _buildFilterChip(
                    context,
                    cat.displayName,
                    catalog.selectedCategory == cat,
                    () {
                      catalog.updateCategory(cat);
                      setState(() {});
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Price Range Filter
          Text(
            'Price Range: \$${catalog.minPrice.round()} - \$${catalog.maxPrice.round()}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          RangeSlider(
            values: RangeValues(catalog.minPrice, catalog.maxPrice),
            min: 0,
            max: 3000,
            divisions: 30,
            labels: RangeLabels(
              '\$${catalog.minPrice.round()}',
              '\$${catalog.maxPrice.round()}',
            ),
            onChanged: (values) {
              catalog.updatePriceRange(values.start, values.end);
              setState(() {});
            },
          ),
          const SizedBox(height: 16),

          // Sort Filter
          Text('Sort By', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildSortButton(context, 'Name', catalog.sortBy == 'name', () {
                catalog.updateSort('name');
                setState(() {});
              }),
              const SizedBox(width: 8),
              _buildSortButton(context, 'Price', catalog.sortBy == 'price', () {
                catalog.updateSort('price');
                setState(() {});
              }),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  /// Build filter chip
  Widget _buildFilterChip(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
        backgroundColor: Colors.white,
        selectedColor: Colors.blue.shade100,
        side: BorderSide(color: isSelected ? Colors.blue : Colors.grey[300]!),
      ),
    );
  }

  /// Build sort button
  Widget _buildSortButton(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: isSelected ? Colors.blue : Colors.grey[300]!),
          backgroundColor: isSelected ? Colors.blue.shade50 : Colors.white,
        ),
        onPressed: onTap,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.blue : Colors.grey[700],
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  /// Build empty state
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No products found',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  /// Build products grid
  Widget _buildProductsGrid(BuildContext context, CatalogProvider catalog) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossCount = constraints.maxWidth > 1200
            ? 4
            : constraints.maxWidth > 600
            ? 3
            : 2;

        return MasonryGridView.count(
          crossAxisCount: crossCount,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          padding: const EdgeInsets.all(16),
          itemCount: catalog.products.length,
          itemBuilder: (context, index) {
            final item = catalog.products[index];
            return ProductCard(item: item);
          },
        );
      },
    );
  }
}

/// ProductCard - Individual product card widget
class ProductCard extends StatelessWidget {
  final Item item;

  const ProductCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();

    return GestureDetector(
      onTap: () => context.push('/catalog/detail/${item.id}'),
      child: Card(
        elevation: 2,
        shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),

                // Favorite Button
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                      icon: Icon(
                        favorites.isFavorite(item.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: favorites.isFavorite(item.id)
                            ? Colors.red
                            : Colors.grey[600],
                        size: 20,
                      ),
                      onPressed: () => favorites.toggleFavorite(item.id),
                    ),
                  ),
                ),
              ],
            ),

            // Product Info
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.desc,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${item.price.toStringAsFixed(0)}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade600,
                            ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.category.displayName,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
