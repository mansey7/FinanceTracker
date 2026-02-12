import '../entities/transaction.dart';

// Abstract Class for Transaction Repository
abstract class TransactionRepository {
  List<Transaction> getAllTransactions();

  Future<void> addTransaction(Transaction transaction);

  Future<void> updateTransaction(Transaction transaction);

  Future<void> deleteTransaction(String id);

  int calculateBalance();
}
