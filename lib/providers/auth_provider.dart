import 'package:flutter/material.dart';

enum AuthState {
  idle,
  loading,
  success,
  error,
}

class AuthProvider extends ChangeNotifier {
  AuthState authState = AuthState.idle;

  String? errorMessage;

  void continueAsGuest() {
    authState = AuthState.success;
    notifyListeners();
  }

  Future<bool> login(
      String email,
      String password,
      ) async {
    authState = AuthState.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    authState = AuthState.success;
    notifyListeners();

    return true;
  }

  Future<bool> signup(
      String email,
      String password,
      String name,
      ) async {
    authState = AuthState.loading;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    authState = AuthState.success;
    notifyListeners();

    return true;
  }
}