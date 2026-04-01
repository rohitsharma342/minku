class DishModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final bool isAvailable;
  final List<String> ingredients;
  final int prepTime;
  final int calories;
  final bool isVegetarian;
  final bool isSpicy;

  DishModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.isAvailable,
    required this.ingredients,
    required this.prepTime,
    required this.calories,
    required this.isVegetarian,
    required this.isSpicy,
  });
}