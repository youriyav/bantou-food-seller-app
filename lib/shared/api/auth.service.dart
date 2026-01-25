import 'dart:async'; // 1. Import 'dart:async' for TimeoutException
import 'dart:convert';
import 'package:innov/core/constants/constant_app.dart';
import 'package:flutter/material.dart';
import 'package:innov/shared/models/brand.model.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:http/http.dart' as http;
import 'package:innov/shared/models/user_brand.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'api.service.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:provider/provider.dart';

class AuthService {
  final apiService = ApiService(baseUrl: baseUrl);
  Future<UserModel?> login({
    required String username,
    required String password,
  }) async
  {
    final body = {
      'email': username,
      'password': password,
    };

    try {
      final response = await apiService
          .post("auth/login", body: body)
          .timeout(const Duration(seconds: 15)); // e.g., 15-second timeout

      //final data = json.decode(response) as Map<String, dynamic>;
      final data = response["data"] as Map<String, dynamic>;
      print(response["data"]);

      return UserModel(
        id: data['user']['id'],
        accessToken: data['access_token'],
        refreshToken: data['refresh_token'],
      );
      /*
      email: data['user']['email'],
        firstName: data['user']['first_name'],
        lastName: data['user']['last_name'],
        isAdmin: data['user']['isAdmin'],
        role: data['user']['role'],

      * */
      // 3. Specifically catch TimeoutException
    } catch (_) {
      rethrow;
     }
    // 4. REMOVED the 'finally' block that was causing the bug.
    // The function will now correctly return a UserModel on success or throw on failure.
  }
  Future<UserBrand?> getProfil(BuildContext context ) async
  {
    //we retrieve stored token
  final authProvider = context.read<AuthProvider>();
  final currentUser=authProvider.user;
    try {
      final token=currentUser?.accessToken!;

      final header= {'Authorization': 'Bearer $token'};
      final response = await apiService
          .get("auth/profile", headers: header)
          .timeout(const Duration(seconds: 15)); // e.g., 15-second timeout
      //print(response);
      final data = response as Map<String, dynamic>;
      final status=data["success"] as bool;
      if(!status)
        throw ApiException(statusCode: 400, message: "Le serveur a retourné un problème");
      final datas=data["data"] ;
      //--------------- user infos --------------\\
      final role= datas['role'];
      final email= datas['email'];
      final first_name= datas['first_name'];
      final last_name= datas['last_name'];
      final phone= datas['phone'];
      final address= datas['address'];
      final isAdmin= datas['isAdmin'];
      final user=UserModel(
          role: role,
          email: email,
          firstName: first_name,
          lastName: last_name,
        isAdmin: isAdmin,
        accessToken: token,
        id: currentUser?.id,
        refreshToken: currentUser?.refreshToken
      );
      var brand = BrandModel.fromJson(datas['brand']);
      return UserBrand(user,brand);
    } catch (_) {
      print("-------------- error --------------");
      rethrow;
     }
    // 4. REMOVED the 'finally' block that was causing the bug.
    // The function will now correctly return a UserModel on success or throw on failure.
  }
}
