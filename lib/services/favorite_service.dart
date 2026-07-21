import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/favorite_model.dart';
import '../services/api_service.dart';

class FavoriteService {
  Future<List<FavoriteModel>> getFavorites(int userId) async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/favorites/$userId"),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((e) => FavoriteModel.fromJson(e))
          .toList();
    }

    throw Exception("Failed to load favorites");
  }

  Future<void> removeFavorite(
    int userId,
    int busId,
  ) async {
    final response = await http.delete(
      Uri.parse("${ApiService.baseUrl}/favorites/$userId/$busId"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to remove favorite");
    }
  }

  Future<void> addFavorite(
    int userId,
    int busId,
  ) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/favorites/$userId/$busId"),
    );

    if (response.statusCode != 200 &&
        response.statusCode != 201) {
      throw Exception("Failed to add favorite");
    }
  }
}