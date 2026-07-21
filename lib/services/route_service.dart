import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/route_model.dart';
import 'api_service.dart';

class RouteService {
  static Future<List<RouteStop>> getRoute(String busNumber) async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/routes/$busNumber"),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data.map((e) => RouteStop.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load route");
    }
  }
}