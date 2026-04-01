import 'package:flutter/foundation.dart';
import '../models/cart_item_model.dart';
import '../models/dish_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => List.unmodifiable(_items);
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount => _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  
  bool get isEmpty => _items.isEmpty;

  void addToCart(DishModel dish, {int quantity = 1, String specialInstructions = ''}) {
    final existingIndex = _items.indexWhere((item) => item.dish.id == dish.id);
    
    if (existingIndex != -1) {
      _items[existingIndex].quantity += quantity;
      if (specialInstructions.isNotEmpty) {
        _items[existingIndex].specialInstructions = specialInstructions;
      }
    } else {
      _items.add(CartItemModel(
        dish: dish,
        quantity: quantity,
        specialInstructions: specialInstructions,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String dishId) {
    _items.removeWhere((item) => item.dish.id == dishId);
    notifyListeners();
  }

  void updateQuantity(String dishId, int quantity) {
    if (quantity < 1) {
      removeFromCart(dishId);
      return;
    }
    
    final index = _items.indexWhere((item) => item.dish.id == dishId);
    if (index != -1) {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }

  void incrementQuantity(String dishId) {
    final index = _items.indexWhere((item) => item.dish.id == dishId);
    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String dishId) {
    final index = _items.indexWhere((item) => item.dish.id == dishId);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(String dishId) {
    return _items.any((item) => item.dish.id == dishId);
  }

  int getQuantity(String dishId) {
    final item = _items.firstWhere(
      (item) => item.dish.id == dishId,
      orElse: () => CartItemModel(dish: DishModel(
        id: '',
        name: '',
        description: '',
        price: 0,
        imageUrl: '',
        category: '',
        rating: 0,
        reviewCount: 0,
        isAvailable: false,
        ingredients: [],
        prepTime: 0,
        calories: 0,
        isVegetarian: false,
        isSpicy: false,
      ), quantity: 0),
    );
    return item.quantity;
  }
}