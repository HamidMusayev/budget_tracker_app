import '../entities/budget_entity.dart';
import '../repositories/i_budget_repository.dart';

// Use Cases - Single Responsibility Principle

class GetBudgetsUseCase {
  final IBudgetRepository _repository;

  GetBudgetsUseCase(this._repository);

  Future<List<BudgetEntity>> execute() async {
    return await _repository.getBudgets();
  }
}

class AddBudgetUseCase {
  final IBudgetRepository _repository;

  AddBudgetUseCase(this._repository);

  Future<void> execute(BudgetEntity budget) async {
    await _repository.saveBudget(budget);
  }
}

class UpdateBudgetsUseCase {
  final IBudgetRepository _repository;

  UpdateBudgetsUseCase(this._repository);

  Future<void> execute(List<BudgetEntity> budgets) async {
    await _repository.saveBudgets(budgets);
  }
}
