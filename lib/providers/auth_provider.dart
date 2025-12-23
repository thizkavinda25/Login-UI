import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String _error = '';
   bool _isLoggedIn = false;

  String get error => _error;
  bool get isLoggedIn => _isLoggedIn;

  void login(String email, String password) {

    _error = '';
    _isLoggedIn = false;
    notifyListeners();

    if (email != 'thiz@gmail.com' || password != '12345') {
      _error = 'Incorrect email or password';
      notifyListeners();
    } else {
      _isLoggedIn = true;
    }
  }
}
