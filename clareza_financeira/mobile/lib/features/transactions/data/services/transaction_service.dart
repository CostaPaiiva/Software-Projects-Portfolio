import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/utils/api_error.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';

class TransactionService {
  final AuthService _authService;

  TransactionService(this._authService);

  Future<List<Transaction>> getTransactions({Map<String, String>? filters}) async {
    final token = await _authService.getToken();
    var uri = Uri.parse('$apiBaseUrl/transactions').replace(queryParameters: filters);

    final response = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = unwrapApiResponse(jsonDecode(response.body)) as List<dynamic>;
      return data.map((json) => Transaction.fromJson(json)).toList();
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao carregar transacoes.'));
    }
  }

  Future<Transaction> createTransaction(Transaction transaction) async {
    final token = await _authService.getToken();
    final response = await http.post(
      Uri.parse('$apiBaseUrl/transactions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(transaction.toJson()),
    );

    if (response.statusCode == 201) {
      return Transaction.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao criar transacao.'));
    }
  }

  Future<Transaction> updateTransaction(String id, Transaction transaction) async {
    final token = await _authService.getToken();
    final response = await http.put(
      Uri.parse('$apiBaseUrl/transactions/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(transaction.toJson()),
    );

    if (response.statusCode == 200) {
      return Transaction.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao atualizar transacao.'));
    }
  }

  Future<void> deleteTransaction(String id) async {
    final token = await _authService.getToken();
    final response = await http.delete(
      Uri.parse('$apiBaseUrl/transactions/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao excluir transacao.'));
    }
  }
}

