import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';

class DashboardService {
  final AuthService _authService;

  DashboardService(this._authService);

  Future<DashboardSummary> getSummary() async {
    final token = await _authService.getToken();
    if (token == null) {
      throw Exception('Authentication token not found.');
    }

    final response = await http.get(
      Uri.parse('$apiBaseUrl/dashboard/summary'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return DashboardSummary.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load dashboard summary.');
    }
  }

  Future<List<Insight>> getInsights() async {
    final token = await _authService.getToken();
    if (token == null) {
      throw Exception('Authentication token not found.');
    }
    
    final response = await http.get(
      Uri.parse('$apiBaseUrl/insights'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => Insight.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load insights.');
    }
  }
}

