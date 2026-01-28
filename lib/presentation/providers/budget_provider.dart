import 'package:flutter/foundation.dart';
import '../../domain/entities/budget_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/usecases/budget_usecases.dart';
import '../../domain/usecases/transaction_usecases.dart';

// State Management - Observer Pattern
class BudgetProvider extends ChangeNotifier {
  final GetTransactionsUseCase _getTransactionsUseCase;
  final AddTransactionUseCase _addTransactionUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;
  final GetBudgetsUseCase _getBudgetsUseCase;
  final AddBudgetUseCase _addBudgetUseCase;

  List<TransactionEntity> _transactions = [];
  List<BudgetEntity> _budgets = [];
  bool _isLoading = false;

  BudgetProvider({
    required GetTransactionsUseCase getTransactionsUseCase,
    required AddTransactionUseCase addTransactionUseCase,
    required DeleteTransactionUseCase deleteTransactionUseCase,
    required GetBudgetsUseCase getBudgetsUseCase,
    required AddBudgetUseCase addBudgetUseCase,
  })  : _getTransactionsUseCase = getTransactionsUseCase,
        _addTransactionUseCase = addTransactionUseCase,
        _deleteTransactionUseCase = deleteTransactionUseCase,
        _getBudgetsUseCase = getBudgetsUseCase,
        _addBudgetUseCase = addBudgetUseCase;

  // Getters
  List<TransactionEntity> get transactions => List.unmodifiable(_transactions);
  List<BudgetEntity> get budgets => List.unmodifiable(_budgets);
  bool get isLoading => _isLoading;

  // Load data
  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final transactionsResult = await _getTransactionsUseCase.execute();
      final budgetsResult = await _getBudgetsUseCase.execute();

      _transactions = transactionsResult;
      _transactions.sort((a, b) => b.date.compareTo(a.date));
      _budgets = budgetsResult;
    } catch (e) {
      // Handle error - could add error state
      debugPrint('Error loading data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add transaction
  Future<void> addTransaction(TransactionEntity transaction) async {
    try {
      await _addTransactionUseCase.execute(transaction);
      _transactions.add(transaction);
      _transactions.sort((a, b) => b.date.compareTo(a.date));
      notifyListeners();
    } catch (e) {
      debugPrint('Error adding transaction: $e');
      rethrow;
    }
  }

  // Delete transaction
  Future<void> deleteTransaction(String id) async {
    try {
      await _deleteTransactionUseCase.execute(id);
      _transactions.removeWhere((t) => t.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting transaction: $e');
      rethrow;
    }
  }

  // Add budget
  Future<void> addBudget(BudgetEntity budget) async {
    try {
      await _addBudgetUseCase.execute(budget);
      _budgets.removeWhere((b) => b.category == budget.category);
      _budgets.add(budget);
      notifyListeners();
    } catch (e) {
      debugPrint('Error adding budget: $e');
      rethrow;
    }
  }
}
