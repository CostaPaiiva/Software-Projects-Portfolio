import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/services/secure_storage_service.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/domain/entities/user.dart';

class AuthService {
  final SecureStorageService _storageService = SecureStorageService();
  final String _tokenKey = 'jwt_token';
  static const Duration _requestTimeout = Duration(seconds: 15);

  Future<String?> getToken() async {
    return await _storageService.read(_tokenKey);
  }

  Future<void> _saveToken(String token) async {
    await _storageService.write(_tokenKey, token);
  }

  Future<void> logout() async {
    await _storageService.delete(_tokenKey);
  }

  String _friendlyConnectionError(Object error) {
    if (error is SocketException) {
      return 'Nao foi possivel conectar a API. Verifique se o backend esta rodando '
          'e se a URL informada em API_BASE_URL esta correta.';
    }

    return 'Falha de conexao com a API.';
  }

  Exception _timeoutException() {
    return Exception(
      'A API demorou demais para responder. Verifique se o backend esta rodando.',
    );
  }

  Future<User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/auth/register'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'email': email,
              'password': password,
            }),
          )
          .timeout(_requestTimeout);

      final data = jsonDecode(response.body);
      final payload = unwrapApiResponse(data);

      if (response.statusCode == 201) {
        await _saveToken(payload['token']);
        return User.fromJson(payload['user']);
      } else {
        throw Exception(
          data['message'] ?? payload['message'] ?? 'Failed to register',
        );
      }
    } on SocketException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    } on TimeoutException {
      throw _timeoutException();
    } on http.ClientException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    }
  }

  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/auth/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'email': email,
              'password': password,
            }),
          )
          .timeout(_requestTimeout);

      final data = jsonDecode(response.body);
      final payload = unwrapApiResponse(data);

      if (response.statusCode == 200) {
        await _saveToken(payload['token']);
        return User.fromJson(payload['user']);
      } else {
        throw Exception(
          data['message'] ?? payload['message'] ?? 'Failed to login',
        );
      }
    } on SocketException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    } on TimeoutException {
      throw _timeoutException();
    } on http.ClientException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    }
  }

  Future<User> getMe() async {
    final token = await getToken();
    if (token == null) {
      throw Exception('No token found');
    }

    try {
      final response = await http
          .get(
            Uri.parse('$apiBaseUrl/auth/me'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(_requestTimeout);

      final data = jsonDecode(response.body);
      final payload = unwrapApiResponse(data);

      if (response.statusCode == 200) {
        return User.fromJson(payload);
      } else {
        // If token is invalid, logout
        await logout();
        throw Exception(data['message'] ?? payload['message'] ?? 'Invalid token');
      }
    } on SocketException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    } on TimeoutException {
      throw _timeoutException();
    } on http.ClientException catch (error) {
      throw Exception(_friendlyConnectionError(error));
    }
  }
}

