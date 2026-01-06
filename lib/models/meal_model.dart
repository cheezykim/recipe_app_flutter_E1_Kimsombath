class Meal {
  final String id;
  final String meal;
  final String category;
  final String area;
  final String instructions;
  final String mealThumb;
  final String? tags;
  final String? youtube;
  final String? source;
  final List<Ingredient>? ingredients;
  final String? drinkAlternate;
  final String categoryId;

  Meal({
    required this.id,
    required this.meal,
    required this.category,
    required this.area,
    required this.instructions,
    required this.mealThumb,
    this.tags,
    this.youtube,
    this.source,
    this.ingredients,
    this.drinkAlternate,
    required this.categoryId,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'] ?? '',
      meal: json['meal'] ?? '',
      category: json['category'] ?? '',
      area: json['area'] ?? '',
      instructions: json['instructions'] ?? '',
      mealThumb: json['mealThumb'] ?? '',
      tags: json['tags'],
      youtube: json['youtube'],
      source: json['source'],
      ingredients: (json['ingredients'] as List<dynamic>?)
          ?.map((i) => Ingredient.fromJson(i as Map<String, dynamic>))
          .toList(),
      drinkAlternate: json['drinkAlternate'],
      categoryId: json['categoryId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'meal': meal,
      'category': category,
      'area': area,
      'instructions': instructions,
      'mealThumb': mealThumb,
      'tags': tags,
      'youtube': youtube,
      'source': source,
      'ingredients': ingredients?.map((i) => i.toJson()).toList(),
      'drinkAlternate': drinkAlternate,
      'categoryId': categoryId,
    };
  }
}

class Ingredient {
  final String ingredient;
  final String measure;

  Ingredient({required this.ingredient, required this.measure});

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      ingredient: json['ingredient'] ?? '',
      measure: json['measure'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ingredient': ingredient,
      'measure': measure,
    };
  }
}

class Category {
  final String id;
  final String category;
  final String categoryDescription;
  final String categoryThumb;

  Category({
    required this.id,
    required this.category,
    required this.categoryDescription,
    required this.categoryThumb,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      category: json['category'] ?? '',
      categoryDescription: json['categoryDescription'] ?? '',
      categoryThumb: json['categoryThumb'] ?? '',
    );
  }
}