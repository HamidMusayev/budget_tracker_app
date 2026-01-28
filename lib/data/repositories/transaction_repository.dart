import 'dart:convert';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/i_transaction_repository.dart';
import '../datasources/i_local_data_source.dart';
import '../models/transaction_model.dart';

// Repository Implementation - Single Responsibility Principle
class TransactionRepository implements ITransactionRepository {
  final ILocalDataSource _localDataSource;
  static const String _transactionsKey = 'transactions';

  TransactionRepository(this._localDataSource);

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    try {
      final String? data = await _localDataSource.getString(_transactionsKey);
      if (data == null) return [];

      final List<dynamic> jsonList = jsonDecode(data);
      return jsonList
          .map((json) => TransactionModel.fromJson(json).toEntity())
          .toList();
    } catch (e) {
      // Log error in production
      return [];
    }
  }

  @override
  Future<void> saveTransaction(TransactionEntity transaction) async {
    final transactions = await getTransactions();
    transactions.add(transaction);
    await saveTransactions(transactions);
  }

  @override
  Future<void> saveTransactions(List<TransactionEntity> transactions) async {
    try {
      final models = transactions.map((e) => TransactionModel.fromEntity(e));
      final String data = jsonEncode(models.map((m) => m.toJson()).toList());
      await _localDataSource.setString(_transactionsKey, data);
    } catch (e) {
      // Log error in production
      rethrow;
    }
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final transactions = await getTransactions();
    transactions.removeWhere((t) => t.id == id);
    await saveTransactions(transactions);
  }
}
