import '../repositories/transaction_repository.dart';

// Delete Transaction Use Case
class DeleteTransactionUseCase {
  final TransactionRepository _repository;
  const DeleteTransactionUseCase(this._repository);

  Future<void> call(String id) {
    return _repository.deleteTransaction(id);
  }
}
