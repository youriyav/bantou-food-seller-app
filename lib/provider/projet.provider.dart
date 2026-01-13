import 'package:innov/shared/api/auth.service.dart';
import 'package:innov/shared/models/user.model.dart';
import 'package:innov/shared/session.service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final SessionService _sessionService = SessionService();

  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;

  Future<void> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await _authService.login(
        username: username,
        password: password,
      );
      await _sessionService.saveSession(user: _user!);
    }
    catch (_) {
      _user = null;
    }
    finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    await _sessionService.clear();
    notifyListeners();
  }
}
