import '../repositories/transaction_repository.dart';

// Get Balance Use Case
class GetBalanceUseCase {
  final TransactionRepository _repository;
  const GetBalanceUseCase(this._repository);

  int call() {
    return _repository.calculateBalance();
  }
}
