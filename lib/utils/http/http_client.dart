import 'dart:convert';

import 'package:http/http.dart' as http;

class HHttpHelper {
  static const String baseUrl = "https://api.example.com/";

  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(Uri.parse(baseUrl + endpoint));
    if (response.statusCode == 200) {
      return _handleResponse(response.body as http.Response);
    }
    throw Exception('Failed to load data');
  }

  static Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse(baseUrl + endpoint),
      headers: {'Content-Type': 'application/json'},
      body: data,
    );
    if (response.statusCode == 200) {
      return _handleResponse(response.body as http.Response);
    }
    throw Exception('Failed to post data');
  }

  static Future<Map<String, dynamic>> put(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.put(
      Uri.parse(baseUrl + endpoint),
      headers: {'Content-Type': 'application/json'},
      body: data,
    );
    if (response.statusCode == 200) {
      return _handleResponse(response.body as http.Response);
    }
    throw Exception('Failed to update data');
  }

  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(Uri.parse(baseUrl + endpoint));
    if (response.statusCode == 200) {
      return _handleResponse(response.body as http.Response);
    }
    throw Exception('Failed to delete data');
  }

  static Future<Map<String, dynamic>> _handleResponse(
    http.Response response,
  ) async {
    // Implement your response handling logic here
    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    throw Exception('Error: ${response.statusCode}');
  }
}
