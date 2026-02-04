import 'package:flutter/foundation.dart';
import '../models/menu_item.dart';

class FavoritesService extends ChangeNotifier {
  final List<MenuItem> _favorites = [];

  List<MenuItem> get favorites => [..._favorites];

  int get favoritesCount => _favorites.length;

  bool isFavorite(String menuItemId) {
    return _favorites.any((item) => item.id == menuItemId);
  }

  void toggleFavorite(MenuItem menuItem) {
    if (isFavorite(menuItem.id)) {
      _favorites.removeWhere((item) => item.id == menuItem.id);
    } else {
      _favorites.add(menuItem);
    }
    notifyListeners();
  }

  void removeFavorite(String menuItemId) {
    _favorites.removeWhere((item) => item.id == menuItemId);
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}
