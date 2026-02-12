import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/transaction.dart';

part 'transaction_state.freezed.dart';

// Transaction Filter enum
enum TransactionFilter { all, income, expense }

// Transaction State Freezed class.
@freezed
abstract class TransactionState with _$TransactionState {
  const factory TransactionState({
    @Default([]) List<Transaction> transactions,
    @Default(TransactionFilter.all) TransactionFilter filter,
    @Default(0.0) int balance,
    @Default(false) bool isLoading,
    String? error,
    DateTime? dateRangeStart,
    DateTime? dateRangeEnd,
  }) = _TransactionState;

  const TransactionState._();

  List<Transaction> get filteredTransactions {
    var result = transactions;

    // Type filter
    if (filter == TransactionFilter.income) {
      result = result.where((t) => t.type == TransactionType.income).toList();
    } else if (filter == TransactionFilter.expense) {
      result = result.where((t) => t.type == TransactionType.expense).toList();
    }

    // Date range filter
    if (dateRangeStart != null) {
      result = result.where((t) => !t.date.isBefore(dateRangeStart!)).toList();
    }
    if (dateRangeEnd != null) {
      // Add one day to include the end date
      result = result
          .where((t) => !t.date.isAfter(dateRangeEnd!.add(Duration(days: 1))))
          .toList();
    }
    var sortedList = result.toList();
    sortedList.sort((a, b) => b.date.compareTo(a.date));
    return sortedList;
  }
}
