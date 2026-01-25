import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/shared/api/api.service.dart';

class PrivateApiService extends ApiService {
  final AuthProvider authProvider;

  PrivateApiService({
    required super.baseUrl,
    required this.authProvider,
    super.timeout,
    Map<String, String>? headers,
  }) : super(
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      ...?headers,
    },
  );

  /// 🔐 Headers with Authorization
  Map<String, String> get _authHeaders {
    final token = authProvider.user?.accessToken;

    if (token == null || token.isEmpty) {
      throw ApiException(
        statusCode: 401,
        message: 'Access token not found',
      );
    }

    return {
      ...defaultHeaders,
      'Authorization': 'Bearer $token',
    };
  }

  // ---------- GET ----------
  @override
  Future<dynamic> get(
      String endpoint, {
        Map<String, String>? headers,
        Map<String, dynamic>? queryParams,
      }) async {
    final uri = Uri.parse('$baseUrl$endpoint')
        .replace(queryParameters: queryParams);

    final response = await http
        .get(
      uri,
      headers: {
        ..._authHeaders,
        ...?headers,
      },
    )
        .timeout(timeout);

    return super.handleResponse(response);
  }

  // ---------- POST ----------
  @override
  Future<dynamic> post(
      String endpoint, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await http
        .post(
      Uri.parse('$baseUrl$endpoint'),
      headers: {
        ..._authHeaders,
        ...?headers,
      },
      body: jsonEncode(body),
    )
        .timeout(timeout);

    return super.handleResponse(response);
  }

  // ---------- PUT ----------
  @override
  Future<dynamic> put(
      String endpoint, {
        Map<String, String>? headers,
        dynamic body,
      }) async {
    final response = await http
        .put(
      Uri.parse('$baseUrl$endpoint'),
      headers: {
        ..._authHeaders,
        ...?headers,
      },
      body: jsonEncode(body),
    )
        .timeout(timeout);

    return super.handleResponse(response);
  }

  // ---------- DELETE ----------
  @override
  Future<dynamic> delete(
      String endpoint, {
        Map<String, String>? headers,
      }) async {
    final response = await http
        .delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: {
        ..._authHeaders,
        ...?headers,
      },
    )
        .timeout(timeout);

    return super.handleResponse(response);
  }
}
