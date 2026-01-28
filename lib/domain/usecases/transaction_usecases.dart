import '../entities/transaction_entity.dart';
import '../repositories/i_transaction_repository.dart';

// Use Cases - Single Responsibility Principle

class GetTransactionsUseCase {
  final ITransactionRepository _repository;

  GetTransactionsUseCase(this._repository);

  Future<List<TransactionEntity>> execute() async {
    return await _repository.getTransactions();
  }
}

class AddTransactionUseCase {
  final ITransactionRepository _repository;

  AddTransactionUseCase(this._repository);

  Future<void> execute(TransactionEntity transaction) async {
    await _repository.saveTransaction(transaction);
  }
}

class DeleteTransactionUseCase {
  final ITransactionRepository _repository;

  DeleteTransactionUseCase(this._repository);

  Future<void> execute(String id) async {
    await _repository.deleteTransaction(id);
  }
}

class UpdateTransactionsUseCase {
  final ITransactionRepository _repository;

  UpdateTransactionsUseCase(this._repository);

  Future<void> execute(List<TransactionEntity> transactions) async {
    await _repository.saveTransactions(transactions);
  }
}
