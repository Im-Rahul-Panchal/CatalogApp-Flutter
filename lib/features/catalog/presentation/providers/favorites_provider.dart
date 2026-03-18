import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = <String>{};

  bool isFavorite(String itemId) => _favoriteIds.contains(itemId);

  void toggleFavorite(String itemId) {
    if (_favoriteIds.contains(itemId)) {
      _favoriteIds.remove(itemId);
    } else {
      _favoriteIds.add(itemId);
    }
    notifyListeners();
  }

  int get favoriteCount => _favoriteIds.length;

  List<String> get favoriteIds => _favoriteIds.toList();

  void addFavorite(String itemId) {
    _favoriteIds.add(itemId);
    notifyListeners();
  }

  void removeFavorite(String itemId) {
    _favoriteIds.remove(itemId);
    notifyListeners();
  }
}
