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
      // Fetch both summary and insights in parallel
      final results = await Future.wait([
        _dashboardService.getSummary(),
        _dashboardService.getInsights(),
      ]);

      _summary = results[0] as DashboardSummary;
      _insights = results[1] as List<Insight>;
      
      _state = DashboardState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = DashboardState.error;
    } finally {
      notifyListeners();
    }
  }
}
