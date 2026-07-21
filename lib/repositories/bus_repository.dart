import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/bus_model.dart';
import '../services/api_service.dart';

class BusRepository {
  Future<List<BusModel>> getBuses() async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/buses"),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      return jsonData
          .map((bus) => BusModel.fromJson(bus))
          .toList();
    } else {
      throw Exception("Failed to load buses");
    }
  }
}