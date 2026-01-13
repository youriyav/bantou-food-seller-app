import 'dart:async'; // 1. Import 'dart:async' for TimeoutException
import 'dart:convert';
import 'package:innov/core/constants/constant_app.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'api.service.dart';

class AuthService {
  final apiService = ApiService(baseUrl: baseUrl);

  Future<UserModel?> login({
    required String username,
    required String password,
  }) async {
    final body = {
      'email': username,
      'password': password,
    };

    try {
      // 2. Add the .timeout() method to the API call
      final response = await apiService
          .post("auth/login", body: body)
          .timeout(const Duration(seconds: 15)); // e.g., 15-second timeout
      // Note: If 'apiService.post' returns a http.Response, you need to check statusCode.
      // Assuming your ApiService handles non-200 responses and throws exceptions.
      // If not, you should add: if (response.statusCode != 200) throw Exception(...)

      //final data = json.decode(response) as Map<String, dynamic>;

      final data = response["data"] as Map<String, dynamic>;

      return UserModel(
        id: data['user']['id'],
        email: data['user']['email'],
        firstName: data['user']['first_name'],
        lastName: data['user']['last_name'],
        isAdmin: data['user']['isAdmin'],
        role: data['user']['role'],
        accessToken: data['access_token'],
        refreshToken: data['refresh_token'],
      );
      // 3. Specifically catch TimeoutException
    } on TimeoutException {
      // You can throw a custom, user-friendly exception here
      throw Exception('The connection timed out. Please try again.');
    } catch (e) {
      print('An error occurred during login: $e');
      // Re-throw the original error or a custom one
      // This allows the UI layer to know something went wrong.
      throw Exception('Invalid credentials or server error.');
    }
    // 4. REMOVED the 'finally' block that was causing the bug.
    // The function will now correctly return a UserModel on success or throw on failure.
  }
}
