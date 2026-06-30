import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/categories/data/services/category_service.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

enum CategoryState { initial, loading, success, error }

class CategoryProvider with ChangeNotifier {
  final CategoryService _categoryService;

  CategoryProvider(this._categoryService);

  CategoryState _state = CategoryState.initial;
  List<Category> _categories = [];
  String? _errorMessage;

  // Getters
  CategoryState get state => _state;
  List<Category> get categories => _categories;
  String? get errorMessage => _errorMessage;

  Future<void> fetchCategories() async {
    _state = CategoryState.loading;
    notifyListeners();

    try {
      _categories = await _categoryService.getCategories();
      _state = CategoryState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = CategoryState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<bool> addCategory(Category category) async {
    _state = CategoryState.loading;
    notifyListeners();

    try {
      final newCategory = await _categoryService.createCategory(category);
      _categories.add(newCategory);
      _sortCategories();
      _state = CategoryState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = CategoryState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCategory(Category category) async {
    _state = CategoryState.loading;
    notifyListeners();

    try {
      final updatedCategory = await _categoryService.updateCategory(category.id, category);
      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index != -1) {
        _categories[index] = updatedCategory;
        _sortCategories();
      }
      _state = CategoryState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = CategoryState.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCategory(String id) async {
     _state = CategoryState.loading;
    notifyListeners();

    try {
      await _categoryService.deleteCategory(id);
      _categories.removeWhere((c) => c.id == id);
      _state = CategoryState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = CategoryState.error;
      notifyListeners();
      return false;
    }
  }

  void _sortCategories() {
    _categories.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }
}
