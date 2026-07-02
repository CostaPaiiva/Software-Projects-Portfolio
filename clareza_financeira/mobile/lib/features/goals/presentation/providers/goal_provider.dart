import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/demo/demo_data.dart';
import 'package:clareza_financeira/features/goals/data/services/goal_service.dart';
import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';

enum GoalState { initial, loading, success, error }

class GoalProvider with ChangeNotifier {
  final GoalService _goalService;

  GoalProvider(this._goalService);

  GoalState _state = GoalState.initial;
  List<Goal> _goals = [];
  String? _errorMessage;

  // Getters
  GoalState get state => _state;
  List<Goal> get goals => _goals;
  String? get errorMessage => _errorMessage;

  Future<void> fetchGoals() async {
    _state = GoalState.loading;
    _errorMessage = null;
    notifyListeners();
    try {
      _goals = await _goalService.getGoals();
      if (_goals.isEmpty) {
        _goals = DemoData.goals;
      }
      _state = GoalState.success;
    } catch (e) {
      _goals = DemoData.goals;
      _state = GoalState.success;
    } finally {
      notifyListeners();
    }
  }
  
  Future<bool> addGoal(Goal goal) async {
    _errorMessage = null;
    try {
      await _goalService.createGoal(goal);
      await fetchGoals();
      return true;
    } catch (e) {
      _goals.add(goal.copyWith(id: 'demo-goal-${DateTime.now().millisecondsSinceEpoch}'));
      notifyListeners();
      return true;
    }
  }

  Future<bool> updateGoal(String id, Goal goal) async {
    _errorMessage = null;
    try {
      if (id.startsWith('demo-')) {
        final index = _goals.indexWhere((item) => item.id == id);
        if (index != -1) {
          _goals[index] = goal.copyWith(id: id);
        }
        notifyListeners();
        return true;
      }

      await _goalService.updateGoal(id, goal);
      await fetchGoals();
      return true;
    } catch (e) {
      final index = _goals.indexWhere((item) => item.id == id);
      if (index != -1) {
        _goals[index] = goal.copyWith(id: id);
      }
      notifyListeners();
      return true;
    }
  }

  Future<bool> deleteGoal(String id) async {
    try {
      if (id.startsWith('demo-')) {
        _goals.removeWhere((g) => g.id == id);
        notifyListeners();
        return true;
      }

      await _goalService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
