import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app_flutter/services/api_service.dart';
import 'package:recipe_app_flutter/services/database_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());
final databaseServiceProvider = Provider((ref) => DatabaseService());

final mealsProvider = FutureProvider((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getMeals();
});

final categoriesProvider = FutureProvider((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getCategories();
});

final randomMealProvider = FutureProvider((ref) async {
  final meals = await ref.watch(mealsProvider.future);
  return meals.isNotEmpty ? (meals..shuffle()).first : null;
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);

final filteredMealsProvider = FutureProvider((ref) async {
  final meals = await ref.watch(mealsProvider.future);
  final selectedCategory = ref.watch(selectedCategoryProvider);
  if (selectedCategory == null) return meals;
  return meals.where((meal) => meal.category == selectedCategory).toList();
});

final favoritesProvider = StreamProvider((ref) async* {
  final db = ref.watch(databaseServiceProvider);
  while (true) {
    final favorites = await db.getFavorites();
    yield favorites;
    await Future.delayed(const Duration(milliseconds: 500));
  }
});

final isFavoriteMealProvider = FutureProvider.family<bool, String>((ref, mealId) async {
  final db = ref.watch(databaseServiceProvider);
  return db.isFavorite(mealId);
});
