import 'package:innov/provider/auth.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class LoginController {

  Future<void> login(String login,String password,BuildContext context)
  async {
    final auth = context.read<AuthProvider>();
    try {
      await auth.login(login, password);
      //return auth.isAuthenticated;
    }catch (e) {
      //print(e);
      //return false;
    }
  }
}