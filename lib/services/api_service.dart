import 'package:dio/dio.dart';
import 'package:recipe_app_flutter/models/meal_model.dart';

class ApiService {
  static const String baseUrl = 'https://meal-db-sandy.vercel.app';
  static const String dbGuid = '868bbde8-6789-40d5-a6cf-ab9185cf1926';
  
  final Dio _dio;

  ApiService() : _dio = Dio();

  Future<List<Meal>> getMeals() async {
    try {
      final response = await _dio.get(
        '$baseUrl/meals',
        options: Options(headers: {'X-DB-NAME': dbGuid}),
      );
      if (response.statusCode == 200) {
        final list = response.data as List;
        return list.map((item) => Meal.fromJson(item as Map<String, dynamic>)).toList();
      }
      throw Exception('Failed to load meals');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Category>> getCategories() async {
    try {
      final response = await _dio.get(
        '$baseUrl/categories',
        options: Options(headers: {'X-DB-NAME': dbGuid}),
      );
      if (response.statusCode == 200) {
        final list = response.data as List;
        return list.map((item) => Category.fromJson(item as Map<String, dynamic>)).toList();
      }
      throw Exception('Failed to load categories');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}