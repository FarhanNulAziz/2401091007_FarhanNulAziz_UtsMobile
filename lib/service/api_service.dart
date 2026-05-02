import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class ApiService {
  static const baseUrl = "https://www.themealdb.com/api/json/v1/1";

  static Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse("$baseUrl/categories.php"));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['categories'] as List;
      return data.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil kategori");
    }
  }

  static Future<List<Meal>> fetchMeals(String category) async {
    final res = await http.get(
      Uri.parse("$baseUrl/filter.php?c=$category"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['meals'] as List;
      return data.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil meals");
    }
  }

  static Future<Meal> fetchDetail(String id) async {
    final res = await http.get(
      Uri.parse("$baseUrl/lookup.php?i=$id"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['meals'][0];
      return Meal.detailFromJson(data);
    } else {
      throw Exception("Gagal mengambil detail");
    }
  }

  static Future<List<Meal>> searchMeals(String keyword) async {
    final res = await http.get(
      Uri.parse("$baseUrl/search.php?s=$keyword"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['meals'];
      if (data == null) return [];
      return (data as List).map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception("Gagal search");
    }
  }
}