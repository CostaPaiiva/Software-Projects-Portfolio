import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';

class DashboardService {
  final AuthService _authService;
  static const Duration _requestTimeout = Duration(seconds: 15);

  DashboardService(this._authService);

  Exception _connectionException() {
    return Exception(
      'Nao foi possivel carregar a dashboard. Verifique se a API e o banco estao respondendo.',
    );
  }

  Future<DashboardSummary> getSummary() async {
    final token = await _authService.getToken();
    if (token == null) {
      throw Exception('Authentication token not found.');
    }

    try {
      final response = await http
          .get(
            Uri.parse('$apiBaseUrl/dashboard/summary'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(_requestTimeout);

      final body = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return DashboardSummary.fromJson(unwrapApiResponse(body));
      }

      throw Exception(body['message'] ?? 'Failed to load dashboard summary.');
    } on SocketException {
      throw _connectionException();
    } on HttpException {
      throw _connectionException();
    } on FormatException {
      throw Exception('A resposta da dashboard veio em formato invalido.');
    } on TimeoutException {
      throw Exception('A dashboard demorou demais para responder.');
    }
  }

  Future<List<Insight>> getInsights() async {
    final token = await _authService.getToken();
    if (token == null) {
      throw Exception('Authentication token not found.');
    }
    
    try {
      final response = await http
          .get(
            Uri.parse('$apiBaseUrl/insights'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(_requestTimeout);

      final body = jsonDecode(response.body);
      if (response.statusCode == 200) {
        final List<dynamic> data = unwrapApiResponse(body) as List<dynamic>;
        return data.map((item) => Insight.fromJson(item)).toList();
      }

      throw Exception(body['message'] ?? 'Failed to load insights.');
    } on SocketException {
      throw _connectionException();
    } on HttpException {
      throw _connectionException();
    } on FormatException {
      throw Exception('A resposta dos insights veio em formato invalido.');
    } on TimeoutException {
      throw Exception('Os insights demoraram demais para responder.');
    }
  }
}

