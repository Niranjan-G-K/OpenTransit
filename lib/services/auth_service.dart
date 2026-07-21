import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_service.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService storageService = StorageService();

  Future<String> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/auth/register"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201) {
      return data["message"];
    } else {
      throw Exception(data["message"]);
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/auth/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      // Save JWT token locally
      await storageService.saveToken(data["token"]);

      return data;
    } else {
      throw Exception(data["message"]);
    }
  }

  Future<void> logout() async {
    await storageService.removeToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await storageService.getToken();
    return token != null && token.isNotEmpty;
  }
}