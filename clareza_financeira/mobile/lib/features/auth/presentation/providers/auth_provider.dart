import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/auth/domain/entities/user.dart';

enum AuthState { uninitialized, authenticated, unauthenticated, loading }

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  AuthState _state = AuthState.uninitialized;
  User? _user;
  String? _errorMessage;

  AuthProvider() {
    tryAutoLogin();
  }

  // Getters
  AuthState get state => _state;
  User? get user => _user;
  String? get errorMessage => _errorMessage;

  void clearError() {
    if (_errorMessage == null) {
      return;
    }
    _errorMessage = null;
    notifyListeners();
  }

  void _setState(AuthState state) {
    _state = state;
    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    _setState(AuthState.loading);
    try {
      _user = await _authService.getMe();
      _setState(AuthState.authenticated);
    } catch (e) {
      _setState(AuthState.unauthenticated);
    }
  }

  Future<bool> login(String email, String password) async {
    _setState(AuthState.loading);
    _errorMessage = null;
    try {
      _user = await _authService.login(email: email, password: password);
      _setState(AuthState.authenticated);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _setState(AuthState.unauthenticated);
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _setState(AuthState.loading);
    _errorMessage = null;
    try {
      _user = await _authService.register(name: name, email: email, password: password);
      _setState(AuthState.authenticated);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _setState(AuthState.unauthenticated);
      return false;
    }
  }

  Future<void> logout() async {
    _setState(AuthState.loading);
    await _authService.logout();
    _user = null;
    _setState(AuthState.unauthenticated);
  }
}

