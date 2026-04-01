import 'package:flutter/material.dart';
import '../models/dish_model.dart';
import '../models/category_model.dart';
import '../data/static_data.dart';

class DishesProvider with ChangeNotifier {
  List<DishModel> _dishes = [];
  List<CategoryModel> _categories = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  List<DishModel> get dishes => _dishes;
  List<CategoryModel> get categories => _categories;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  List<DishModel> get filteredDishes {
    return _dishes.where((dish) {
      final matchesCategory = _selectedCategory == 'All' || dish.category == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          dish.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          dish.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  List<DishModel> get trendingDishes => _dishes.where((d) => d.isTrending).toList();

  Future<void> loadDishes() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _dishes = StaticData.dishes;
    _categories = StaticData.categories;
    _isLoading = false;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  DishModel? getDishById(String id) {
    try {
      return _dishes.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }
}