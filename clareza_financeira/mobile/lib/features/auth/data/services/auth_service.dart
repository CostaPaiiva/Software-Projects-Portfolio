import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/services/secure_storage_service.dart';
import 'package:clareza_financeira/features/auth/domain/entities/user.dart';

class AuthService {
  final SecureStorageService _storageService = SecureStorageService();
  final String _tokenKey = 'jwt_token';

  Future<String?> getToken() async {
    return await _storageService.read(_tokenKey);
  }

  Future<void> _saveToken(String token) async {
    await _storageService.write(_tokenKey, token);
  }

  Future<void> logout() async {
    await _storageService.delete(_tokenKey);
  }

  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$apiBaseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201) {
      await _saveToken(data['token']);
      return User.fromJson(data['user']);
    } else {
      throw Exception(data['message'] ?? 'Failed to register');
    }
  }

  Future<User> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$apiBaseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      await _saveToken(data['token']);
      return User.fromJson(data['user']);
    } else {
      throw Exception(data['message'] ?? 'Failed to login');
    }
  }

  Future<User> getMe() async {
    final token = await getToken();
    if (token == null) {
      throw Exception('No token found');
    }

    final response = await http.get(
      Uri.parse('$apiBaseUrl/auth/me'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return User.fromJson(data);
    } else {
      // If token is invalid, logout
      await logout();
      throw Exception(data['message'] ?? 'Invalid token');
    }
  }
}

