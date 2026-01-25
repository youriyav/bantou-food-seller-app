import 'dart:convert';
import 'package:innov/shared/models/brand.model.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:hive/hive.dart';

class SessionService {
  static const _sessionKey = 'session';
  static const _brandKey = 'brand';
  static const _authBoxName = 'authBox';

  /// Saves the user session to Hive.
  Future<void> saveSession({required UserModel user,BrandModel? brand}) async {
    final box = await Hive.openBox(_authBoxName);
    // user.toJson() converts the UserModel to a Map<String, dynamic>
    await box.put(_sessionKey, user.toJson());
    if(brand != null)
      await box.put(_brandKey, brand.toJson());
  }

  /// Retrieves the user session from Hive.
  /// Returns a UserModel object if a session exists, otherwise returns null.
  /// Retrieves the user session from Hive.
  Future<UserModel?> getSession() async {
    final box = await Hive.openBox(_authBoxName);

    // 1. Get the data as dynamic first
    final data = box.get(_sessionKey);

    if (data != null) {
      // 2. Safely cast/convert the dynamic Map to Map<String, dynamic>
      // Map.from creates a new map from the provided map, allowing key/value casting
      final userMap = Map<String, dynamic>.from(data);

      return UserModel.fromJson(userMap);
    }

    return null;
  }
  Future<BrandModel?> getBrand() async {
    final box = await Hive.openBox(_authBoxName);
    // 1. Get the data as dynamic first
    final data = box.get(_brandKey);
    if (data != null) {
      // 2. Safely cast/convert the dynamic Map to Map<String, dynamic>
      // Map.from creates a new map from the provided map, allowing key/value casting
      final brandMap = Map<String, dynamic>.from(data);
      return BrandModel.fromJson(brandMap);
    }
    return null;
  }


  /// Clears the user session from Hive.
  Future<void> clear() async {
    final box = await Hive.openBox(_authBoxName);
    // Use delete() to remove the specific session key, or clear() to empty the whole box
    await box.delete(_sessionKey);
    await box.delete(_brandKey);
  }
}
