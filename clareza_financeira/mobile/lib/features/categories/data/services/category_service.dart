import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:clareza_financeira/core/constants/api_constants.dart';
import 'package:clareza_financeira/core/utils/api_error.dart';
import 'package:clareza_financeira/core/utils/api_response.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

class CategoryService {
  final AuthService _authService;

  CategoryService(this._authService);

  Future<List<Category>> getCategories() async {
    final token = await _authService.getToken();
    final response = await http.get(
      Uri.parse('$apiBaseUrl/categories'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = unwrapApiResponse(jsonDecode(response.body)) as List<dynamic>;
      return data.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao carregar categorias.'));
    }
  }

  Future<Category> createCategory(Category category) async {
    final token = await _authService.getToken();
    final response = await http.post(
      Uri.parse('$apiBaseUrl/categories'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(category.toJson()),
    );

    if (response.statusCode == 201) {
      return Category.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao criar categoria.'));
    }
  }

  Future<Category> updateCategory(String id, Category category) async {
    final token = await _authService.getToken();
    final response = await http.put(
      Uri.parse('$apiBaseUrl/categories/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(category.toJson()),
    );

    if (response.statusCode == 200) {
      return Category.fromJson(unwrapApiResponse(jsonDecode(response.body)));
    } else {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao atualizar categoria.'));
    }
  }

  Future<void> deleteCategory(String id) async {
    final token = await _authService.getToken();
    final response = await http.delete(
      Uri.parse('$apiBaseUrl/categories/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(extractApiError(response.body, fallback: 'Falha ao excluir categoria.'));
    }
  }
}

