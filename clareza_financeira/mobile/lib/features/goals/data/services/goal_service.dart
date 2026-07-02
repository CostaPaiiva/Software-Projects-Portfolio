import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/utils/api_error.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';

class GoalService {
  final AuthService _authService;

  GoalService(this._authService);

  Future<List<Goal>> getGoals() async {
    final token = await _authService.getToken();
    final response = await http.get(
      Uri.parse('$apiBaseUrl/goals'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = unwrapApiResponse(jsonDecode(response.body)) as List<dynamic>;
      return data.map((json) => Goal.fromJson(json)).toList();
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao carregar metas.'));
    }
  }

  Future<Goal> createGoal(Goal goal) async {
    final token = await _authService.getToken();
    final response = await http.post(
      Uri.parse('$apiBaseUrl/goals'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(goal.toJson()),
    );
    if (response.statusCode == 201) {
      return Goal.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao criar meta.'));
    }
  }

  Future<Goal> updateGoal(String id, Goal goal) async {
    final token = await _authService.getToken();
    final response = await http.put(
      Uri.parse('$apiBaseUrl/goals/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(goal.toJson()),
    );
    if (response.statusCode == 200) {
      return Goal.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao atualizar meta.'));
    }
  }

  Future<void> deleteGoal(String id) async {
    final token = await _authService.getToken();
    final response = await http.delete(
      Uri.parse('$apiBaseUrl/goals/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao excluir meta.'));
    }
  }
}
