import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/demo/demo_data.dart';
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
      if (_categories.isEmpty) {
        _categories = DemoData.categories;
      }
      _state = CategoryState.success;
    } catch (e) {
      _categories = DemoData.categories;
      _state = CategoryState.success;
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
      _categories.add(category.copyWith(id: 'demo-cat-${DateTime.now().millisecondsSinceEpoch}'));
      _sortCategories();
      _state = CategoryState.success;
      notifyListeners();
      return true;
    }
  }

  Future<bool> updateCategory(Category category) async {
    _state = CategoryState.loading;
    notifyListeners();

    try {
      if (category.id.startsWith('demo-')) {
        final index = _categories.indexWhere((c) => c.id == category.id);
        if (index != -1) {
          _categories[index] = category;
          _sortCategories();
        }
        _state = CategoryState.success;
        notifyListeners();
        return true;
      }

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
      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index != -1) {
        _categories[index] = category;
        _sortCategories();
      }
      _state = CategoryState.success;
      notifyListeners();
      return true;
    }
  }

  Future<bool> deleteCategory(String id) async {
     _state = CategoryState.loading;
    notifyListeners();

    try {
      if (id.startsWith('demo-')) {
        _categories.removeWhere((c) => c.id == id);
        _state = CategoryState.success;
        notifyListeners();
        return true;
      }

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
