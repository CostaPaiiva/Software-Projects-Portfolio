import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/utils/api_error.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';

class BudgetService {
  final AuthService _authService;

  BudgetService(this._authService);

  Future<List<Budget>> getBudgets(int month, int year) async {
    final token = await _authService.getToken();
    final response = await http.get(
      Uri.parse('$apiBaseUrl/budgets?month=$month&year=$year'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = unwrapApiResponse(jsonDecode(response.body)) as List<dynamic>;
      return data.map((json) => Budget.fromJson(json)).toList();
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao carregar orcamentos.'));
    }
  }

  Future<Budget> createBudget(Budget budget) async {
    final token = await _authService.getToken();
    final response = await http.post(
      Uri.parse('$apiBaseUrl/budgets'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(budget.toJson()),
    );

    if (response.statusCode == 201) {
      return Budget.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao criar orcamento.'));
    }
  }

  Future<Budget> updateBudget(String id, Budget budget) async {
    final token = await _authService.getToken();
    final response = await http.put(
      Uri.parse('$apiBaseUrl/budgets/$id'),
       headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(budget.toJson()),
    );

    if (response.statusCode == 200) {
      return Budget.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao atualizar orcamento.'));
    }
  }

  Future<void> deleteBudget(String id) async {
    final token = await _authService.getToken();
    final response = await http.delete(
      Uri.parse('$apiBaseUrl/budgets/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao excluir orcamento.'));
    }
  }
}
