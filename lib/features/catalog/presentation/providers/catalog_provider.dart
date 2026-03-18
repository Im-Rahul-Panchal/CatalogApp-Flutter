import 'package:flutter/foundation.dart';
import '../../data/services/catalog_service.dart';
import '../../data/models/item_model.dart';

class CatalogProvider extends ChangeNotifier {
  final CatalogService _service = MockCatalogService();

  List<Item> _products = [];
  List<Item> _filteredProducts = [];
  bool _isLoading = false;
  String _searchQuery = '';
  CatalogCategory? _selectedCategory;
  double _minPrice = 0;
  double _maxPrice = 3000;
  late String _sortBy = 'name'; // 'name', 'price'

  Future<Item?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _service.getProductById(id);
  }

  List<Item> get products => _filteredProducts;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  CatalogCategory? get selectedCategory => _selectedCategory;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  String get sortBy => _sortBy;

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    _products = await _service.getProducts();
    _applyFilters();

    _isLoading = false;
    notifyListeners();
  }

  void updateSearch(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  void updateCategory(CatalogCategory? category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void updatePriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    _applyFilters();
    notifyListeners();
  }

  void updateSort(String sortBy) {
    _sortBy = sortBy;
    _applyFilters();
    notifyListeners();
  }

  void toggleFavorite(Item item) {
    final index = _products.indexWhere((p) => p.id == item.id);
    if (index != -1) {
      _products[index] = _products[index].copyWith(
        isFavorite: !item.isFavorite,
      );
      _applyFilters();
      notifyListeners();
    }
  }

  void _applyFilters() {
    _filteredProducts = _products.where((item) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          item.name.toLowerCase().contains(_searchQuery) ||
          item.desc.toLowerCase().contains(_searchQuery);
      final matchesCategory =
          _selectedCategory == null || item.category == _selectedCategory;
      final matchesPrice = item.price >= _minPrice && item.price <= _maxPrice;
      return matchesSearch && matchesCategory && matchesPrice;
    }).toList();

    switch (_sortBy) {
      case 'price':
        _filteredProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'name':
      default:
        _filteredProducts.sort((a, b) => a.name.compareTo(b.name));
        break;
    }
  }

  List<Item> get favorites =>
      _products.where((item) => item.isFavorite).toList();
}
