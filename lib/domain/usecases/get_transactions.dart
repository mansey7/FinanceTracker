import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

// Get Transactions Use Case
class GetTransactionsUseCase {
  final TransactionRepository _repository;
  const GetTransactionsUseCase(this._repository);

  List<Transaction> call() {
    return _repository.getAllTransactions();
  }
}
