import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_model.dart';
import 'api_service.dart';

class UserService {
  Future<UserModel> getUser(int userId) async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/users/$userId"),
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception("Failed to load user");
  }
}