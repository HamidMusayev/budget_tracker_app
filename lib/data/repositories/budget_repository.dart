import 'dart:convert';
import '../../domain/entities/budget_entity.dart';
import '../../domain/repositories/i_budget_repository.dart';
import '../datasources/i_local_data_source.dart';
import '../models/budget_model.dart';

// Repository Implementation - Single Responsibility Principle
class BudgetRepository implements IBudgetRepository {
  final ILocalDataSource _localDataSource;
  static const String _budgetsKey = 'budgets';

  BudgetRepository(this._localDataSource);

  @override
  Future<List<BudgetEntity>> getBudgets() async {
    try {
      final String? data = await _localDataSource.getString(_budgetsKey);
      if (data == null) return [];

      final List<dynamic> jsonList = jsonDecode(data);
      return jsonList
          .map((json) => BudgetModel.fromJson(json).toEntity())
          .toList();
    } catch (e) {
      // Log error in production
      return [];
    }
  }

  @override
  Future<void> saveBudget(BudgetEntity budget) async {
    final budgets = await getBudgets();
    budgets.removeWhere((b) => b.category == budget.category);
    budgets.add(budget);
    await saveBudgets(budgets);
  }

  @override
  Future<void> saveBudgets(List<BudgetEntity> budgets) async {
    try {
      final models = budgets.map((e) => BudgetModel.fromEntity(e));
      final String data = jsonEncode(models.map((m) => m.toJson()).toList());
      await _localDataSource.setString(_budgetsKey, data);
    } catch (e) {
      // Log error in production
      rethrow;
    }
  }
}
