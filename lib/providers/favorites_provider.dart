import 'package:flutter/foundation.dart';
import '../models/dish_model.dart';
import '../data/static_data.dart';

class FavoritesProvider with ChangeNotifier {
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  
  List<DishModel> get favoriteDishes {
    return StaticData.dishes.where((dish) => _favoriteIds.contains(dish.id)).toList();
  }

  bool isFavorite(String dishId) {
    return _favoriteIds.contains(dishId);
  }

  void toggleFavorite(String dishId) {
    if (_favoriteIds.contains(dishId)) {
      _favoriteIds.remove(dishId);
    } else {
      _favoriteIds.add(dishId);
    }
    notifyListeners();
  }

  void addToFavorites(String dishId) {
    _favoriteIds.add(dishId);
    notifyListeners();
  }

  void removeFromFavorites(String dishId) {
    _favoriteIds.remove(dishId);
    notifyListeners();
  }

  void clearFavorites() {
    _favoriteIds.clear();
    notifyListeners();
  }
}