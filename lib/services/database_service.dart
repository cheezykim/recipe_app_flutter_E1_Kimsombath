import 'package:shared_preferences/shared_preferences.dart';
import 'package:recipe_app_flutter/models/meal_model.dart';
import 'dart:convert';

class DatabaseService {
  static const String _favoritesKey = 'favorite_meals';

  Future<void> addFavorite(Meal meal) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      
      if (!favorites.any((m) => m.id == meal.id)) {
        favorites.add(meal);
        final jsonList = favorites.map((m) => m.toJson()).toList();
        await prefs.setString(_favoritesKey, jsonEncode(jsonList));
        print('Successfully added favorite: ${meal.meal}');
      }
    } catch (e) {
      print('Error adding favorite: $e');
      rethrow;
    }
  }

  Future<void> removeFavorite(String id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      
      favorites.removeWhere((m) => m.id == id);
      final jsonList = favorites.map((m) => m.toJson()).toList();
      await prefs.setString(_favoritesKey, jsonEncode(jsonList));
      print('Successfully removed favorite: $id');
    } catch (e) {
      print('Error removing favorite: $e');
      rethrow;
    }
  }

  Future<List<Meal>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? favoritesJson = prefs.getString(_favoritesKey);
      
      if (favoritesJson == null || favoritesJson.isEmpty) {
        return [];
      }
      
      final List<dynamic> jsonList = jsonDecode(favoritesJson);
      return jsonList.map((json) => Meal.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      print('Error getting favorites: $e');
      return [];
    }
  }

  Future<bool> isFavorite(String id) async {
    try {
      final favorites = await getFavorites();
      return favorites.any((m) => m.id == id);
    } catch (e) {
      print('Error checking favorite: $e');
      return false;
    }
  }
}