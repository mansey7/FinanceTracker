import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

// Add Transaction Use Case
class AddTransactionUseCase {
  final TransactionRepository _repository;
  const AddTransactionUseCase(this._repository);

  Future<void> call(Transaction transaction) {
    return _repository.addTransaction(transaction);
  }
}
