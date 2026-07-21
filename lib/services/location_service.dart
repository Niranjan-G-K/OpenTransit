import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/location_model.dart';
import 'api_service.dart';

class LocationService {
  Future<List<LocationModel>> getLocations() async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/bus-locations"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load locations");
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((location) => LocationModel.fromJson(location))
        .toList();
  }
}