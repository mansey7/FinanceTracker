import '../../domain/entities/transaction.dart' as domain;
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource _dataSource;

  TransactionRepositoryImpl({required TransactionLocalDataSource dataSource})
    : _dataSource = dataSource;

  @override
  List<domain.Transaction> getAllTransactions() {
    return _dataSource.getAll().map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addTransaction(domain.Transaction transaction) async {
    await _dataSource.put(TransactionModel.fromEntity(transaction));
  }

  @override
  Future<void> updateTransaction(domain.Transaction transaction) async {
    await _dataSource.put(TransactionModel.fromEntity(transaction));
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await _dataSource.delete(id);
  }

  @override
  int calculateBalance() {
    int balance = 0;
    for (var transaction in _dataSource.getAll()) {
      if (transaction.type == TransactionType.income) {
        balance += transaction.amount;
      } else {
        balance -= transaction.amount;
      }
    }
    return balance;
  }
}
