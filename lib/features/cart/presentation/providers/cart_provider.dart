import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../catalog/data/models/item_model.dart';

/// CartItem - Represents a single item in the cart with quantity
class CartItem {
  final Item item;
  int quantity;

  CartItem({required this.item, required this.quantity});

  /// Calculate total price for this cart item
  double get total => (item.price) * quantity;
}

/// CartProvider - Manages cart state with persistence
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get itemCount => _items.length;
  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.total);
  bool get isLoading => _isLoading;

  /// Load cart from persistent storage
  Future<void> loadCart() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getStringList('cart') ?? [];
    _items.clear();

    for (final jsonStr in cartJson) {
      try {
        // In full app, deserialize Item from JSON
        // For now, mock - replace with actual deserialization
        // _items.add(CartItem.fromJson(json.decode(jsonStr)));
      } catch (e) {
        // Ignore invalid entries
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Add item to cart or increase quantity if already exists
  void addItem(Item item, {int quantity = 1}) {
    final existingIndex = _items.indexWhere(
      (cartItem) => cartItem.item.id == item.id,
    );
    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(item: item, quantity: quantity));
    }
    _saveCart();
    notifyListeners();
  }

  /// Remove item from cart
  void removeItem(String itemId) {
    _items.removeWhere((cartItem) => cartItem.item.id == itemId);
    _saveCart();
    notifyListeners();
  }

  /// Update quantity for a specific item
  void updateQuantity(String itemId, int quantity) {
    final index = _items.indexWhere((cartItem) => cartItem.item.id == itemId);
    if (index >= 0 && quantity > 0) {
      _items[index].quantity = quantity;
      _saveCart();
      notifyListeners();
    } else if (index >= 0 && quantity <= 0) {
      removeItem(itemId);
    }
  }

  /// Clear all items from cart
  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  /// Save cart to persistent storage
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = _items
        .map((item) => 'mock_${item.item.id}_${item.quantity}')
        .toList();
    await prefs.setStringList('cart', cartJson);
  }
}
