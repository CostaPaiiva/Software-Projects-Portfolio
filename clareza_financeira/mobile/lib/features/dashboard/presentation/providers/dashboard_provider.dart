import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/dashboard/data/services/dashboard_service.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';

enum DashboardState { initial, loading, success, error }

class DashboardProvider with ChangeNotifier {
  final DashboardService _dashboardService;

  DashboardProvider(this._dashboardService);

  DashboardState _state = DashboardState.initial;
  DashboardSummary? _summary;
  List<Insight> _insights = [];
  String? _errorMessage;

  // Getters
  DashboardState get state => _state;
  DashboardSummary? get summary => _summary;
  List<Insight> get insights => _insights;
  String? get errorMessage => _errorMessage;

  Future<void> fetchDashboardData() async {
    _state = DashboardState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _summary = await _dashboardService.getSummary();
      _state = DashboardState.success;
      notifyListeners();
      
      try {
        _insights = await _dashboardService.getInsights();
        notifyListeners();
      } catch (_) {
        _insights = [];
      }
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = DashboardState.error;
    } finally {
      notifyListeners();
    }
  }
}
