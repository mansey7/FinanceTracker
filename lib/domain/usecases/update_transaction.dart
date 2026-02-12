import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

// Update Transaction Use Case
class UpdateTransactionUseCase {
  final TransactionRepository _repository;
  const UpdateTransactionUseCase(this._repository);

  Future<void> call(Transaction transaction) {
    return _repository.updateTransaction(transaction);
  }
}
