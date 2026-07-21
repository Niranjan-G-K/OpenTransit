import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_service.dart';

class CrowdService {
  Future<void> reportCrowd({
    required int busId,
    required String status,
  }) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/crowd/$busId"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "status": status,
      }),
    );

    if (response.statusCode != 201 &&
        response.statusCode != 200) {
      throw Exception("Unable to report crowd");
    }
  }

  Future<String> getCrowdStatus(int busId) async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/crowd/$busId"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return data["crowd_status"];
    }

    return "Unknown";
  }
}