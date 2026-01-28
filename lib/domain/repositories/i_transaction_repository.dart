import '../entities/transaction_entity.dart';

// Repository Interface - Dependency Inversion Principle
abstract class ITransactionRepository {
  Future<List<TransactionEntity>> getTransactions();
  Future<void> saveTransaction(TransactionEntity transaction);
  Future<void> saveTransactions(List<TransactionEntity> transactions);
  Future<void> deleteTransaction(String id);
}
