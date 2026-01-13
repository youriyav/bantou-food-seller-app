import 'package:innov/features/login/login_messages.dart';
import 'package:innov/shared/api/auth.service.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:innov/shared/session.service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final SessionService _sessionService = SessionService();

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // --- NEW: Method to load session on app startup ---
  Future<void> checkSession() async {
    _isLoading = true;
    // We don't necessarily need to notify listeners here if called in main
    // but it helps if the UI is already showing a splash screen
    notifyListeners();

    try {
      final savedUser = await _sessionService.getSession();
      if (savedUser != null) {
        _user = savedUser;
      }
    } catch (e) {
      debugPrint('Error loading session: $e');
      _user = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final loggedUser = await _authService.login(
        username: username,
        password: password,
      );

      if (loggedUser != null) {
        _user = loggedUser;
        print(loggedUser.toJson());
        await _sessionService.saveSession(user: _user!);
      } else {
        throw Exception("Login failed");
      }
    } catch (e) {
      debugPrint(e.toString());
      _user = null;
      _setError(LoginMessages.loginFailed);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    try {
      await _sessionService.clear();
      _user = null;
    } catch (e) {
      _setError('Failed to logout');
    } finally {
      notifyListeners();
    }
  }
}
