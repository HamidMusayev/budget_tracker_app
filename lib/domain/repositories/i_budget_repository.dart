import '../entities/budget_entity.dart';

// Repository Interface - Dependency Inversion Principle
abstract class IBudgetRepository {
  Future<List<BudgetEntity>> getBudgets();
  Future<void> saveBudget(BudgetEntity budget);
  Future<void> saveBudgets(List<BudgetEntity> budgets);
}
