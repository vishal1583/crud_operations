import 'dart:convert';
import 'package:http/http.dart' as http;

// base API service for making HTTP requests

class ApiService {

  ApiService({http.Client? client}) : client = client ?? http.Client();

  static const String baseUrl = 'http://127.0.0.1:8000/api/v1';
  static const defaultRequestHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  final http.Client client;

  // Generic GET request
  Future<dynamic> get(String endpoint) async {
    final response = await client.get(Uri.parse('$baseUrl$endpoint'));
    return _handleResponse(response);
  }

  // Generic POST request
  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final response = await client.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: defaultRequestHeaders,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  // Generic PUT request
  Future<dynamic> put(String endpoint, Map<String, dynamic> body) async {
    final response = await client.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: defaultRequestHeaders,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  // Generic DELETE request
  Future<dynamic> delete(String endpoint) async {
    final response = await client.delete(Uri.parse('$baseUrl$endpoint'));
    return _handleResponse(response);
  }

  
  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body.isNotEmpty ? jsonDecode(response.body) : null;

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    } else {
      throw Exception('Error: $statusCode, ${body?['message'] ?? response.body}');
    }
  }


}

