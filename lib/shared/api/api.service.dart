import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  final Map<String, String> defaultHeaders;
  final Duration timeout;

  ApiService({
    required this.baseUrl,
    this.timeout = const Duration(seconds: 10), // ⏱ default timeout
    Map<String, String>? headers,
  }) : defaultHeaders = headers ??
      {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  // ---------- GET ----------
  Future<dynamic> get(
      String endpoint, {
        Map<String, String>? headers,
        Map<String, dynamic>? queryParams,
      }) async {
    final uri = Uri.parse('$baseUrl$endpoint').replace(
      queryParameters: queryParams,
    );

    final response = await http.get(
      uri,
      headers: {...defaultHeaders, ...?headers},
    ).timeout(timeout);

    return _handleResponse(response);
  }

  // ---------- POST ----------
  Future<dynamic> post(
      String endpoint, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
      body: jsonEncode(body),
    ).timeout(timeout);

    return _handleResponse(response);
  }

  // ---------- PUT / UPDATE ----------
  Future<dynamic> put(
      String endpoint, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await http.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
      body: jsonEncode(body),
    ).timeout(timeout);

    return _handleResponse(response);
  }

  // ---------- DELETE ----------
  Future<dynamic> delete(
      String endpoint, {
        Map<String, String>? headers,
      }) async {
    final response = await http.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: {...defaultHeaders, ...?headers},
    ).timeout(timeout);

    return _handleResponse(response);
  }

  // ---------- Response handler ----------
  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      return response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;
    } else {
      throw ApiException(
        statusCode: statusCode,
        message: response.body,
      );
    }
  }
}

// ---------- Custom Exception ----------
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({
    required this.statusCode,
    required this.message,
  });

  @override
  String toString() => 'ApiException ($statusCode): $message';
}
