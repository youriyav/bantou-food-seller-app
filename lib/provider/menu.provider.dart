import 'package:flutter/material.dart';
import 'package:innov/core/constants/constant_app.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:innov/shared/api/api.service.dart'; // Ensure you have your Dio/Http service here
import 'package:provider/provider.dart';

class MenuProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService(baseUrl: baseUrl);


  List<dynamic> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<dynamic> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetch the menu for the vendor's restaurant
  /// API: GET /vendor/menu
  Future<void> fetchMenu(String brandId) async {
    print('----------------------- $brandId --------------');
   // final authProvider = context.read<AuthProvider>();
    //final currentBrand=authProvider.brand;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // In a real scenario, the restaurantId is handled by the backend
      // via the JWT token sent in the headers.
      final response = await _apiService.get('/vendor/menu');

      if (response.statusCode == 200) {
        // According to spec.txt response structure: { "categories": [...] }
        _categories = response.data['categories'] ?? [];
      } else {
        _errorMessage = "Impossible de récupérer le menu";
      }
    } catch (e) {
      debugPrint("MenuProvider Error: $e");
      _errorMessage = "Erreur de connexion au serveur";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Helper to get items for a specific category index
  List<dynamic> getItemsForCategory(int index) {
    if (index >= 0 && index < _categories.length) {
      return _categories[index]['items'] ?? [];
    }
    return [];
  }
}