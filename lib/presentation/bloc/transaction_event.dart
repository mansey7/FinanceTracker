import '../../domain/entities/transaction.dart';
import 'transaction_state.dart';

// Sealed Transaction Event class.
sealed class TransactionEvent {
  const TransactionEvent();
}

class LoadTransactions extends TransactionEvent {
  const LoadTransactions();
}

class AddTransaction extends TransactionEvent {
  final int amount;
  final String category;
  final TransactionType type;
  final DateTime date;
  final String? notes;

  const AddTransaction({
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
    this.notes,
  });
}

class DeleteTransaction extends TransactionEvent {
  final String id;
  const DeleteTransaction(this.id);
}

class UpdateTransaction extends TransactionEvent {
  final Transaction transaction;
  const UpdateTransaction(this.transaction);
}

class SetFilter extends TransactionEvent {
  final TransactionFilter filter;
  const SetFilter(this.filter);
}

class SetDateRange extends TransactionEvent {
  final DateTime? start;
  final DateTime? end;
  const SetDateRange({this.start, this.end});
}
