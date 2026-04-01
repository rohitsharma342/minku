import 'dish_model.dart';

class CartItemModel {
  final DishModel dish;
  int quantity;
  String specialInstructions;

  CartItemModel({
    required this.dish,
    this.quantity = 1,
    this.specialInstructions = '',
  });

  double get totalPrice => dish.price * quantity;

  CartItemModel copyWith({
    DishModel? dish,
    int? quantity,
    String? specialInstructions,
  }) {
    return CartItemModel(
      dish: dish ?? this.dish,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}