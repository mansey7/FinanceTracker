import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/usecases/add_transaction.dart';
import '../../domain/usecases/delete_transaction.dart';
import '../../domain/usecases/get_balance.dart';
import '../../domain/usecases/get_transactions.dart';
import '../../domain/usecases/update_transaction.dart';
import 'transaction_event.dart';
import 'transaction_state.dart';

// Transaction Bloc, this is the main bloc for the transaction feature.
// It is responsible for handling all the events related to transactions.
class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final GetTransactionsUseCase _getTransactions;
  final AddTransactionUseCase _addTransaction;
  final DeleteTransactionUseCase _deleteTransaction;
  final UpdateTransactionUseCase _updateTransaction;
  final GetBalanceUseCase _getBalance;
  final _uuid = const Uuid();

  TransactionBloc({
    required GetTransactionsUseCase getTransactions,
    required AddTransactionUseCase addTransaction,
    required DeleteTransactionUseCase deleteTransaction,
    required UpdateTransactionUseCase updateTransaction,
    required GetBalanceUseCase getBalance,
  }) : _getTransactions = getTransactions,
       _addTransaction = addTransaction,
       _deleteTransaction = deleteTransaction,
       _updateTransaction = updateTransaction,
       _getBalance = getBalance,
       super(const TransactionState(isLoading: true)) {
    on<LoadTransactions>(_onLoadTransactions);
    on<AddTransaction>(_onAddTransaction);
    on<DeleteTransaction>(_onDeleteTransaction);
    on<UpdateTransaction>(_onUpdateTransaction);
    on<SetFilter>(_onSetFilter);
    on<SetDateRange>(_onSetDateRange);
  }

  // Fetches the current state of the transactions.
  TransactionState _fetchCurrentState() {
    final transactions = _getTransactions();
    final balance = _getBalance();
    return state.copyWith(
      transactions: transactions,
      balance: balance,
      isLoading: false,
      error: null,
    );
  }

  // Handles the LoadTransactions event.
  void _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) {
    try {
      emit(_fetchCurrentState());
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }

  // Handles the AddTransaction event.
  Future<void> _onAddTransaction(
    AddTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      final transaction = Transaction(
        id: _uuid.v4(),
        amount: event.amount,
        category: event.category,
        type: event.type,
        date: event.date,
        notes: event.notes,
      );

      await _addTransaction(transaction);
      emit(_fetchCurrentState());
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  // Handles the DeleteTransaction event.
  Future<void> _onDeleteTransaction(
    DeleteTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _deleteTransaction(event.id);
      emit(_fetchCurrentState());
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  // Handles the UpdateTransaction event.
  Future<void> _onUpdateTransaction(
    UpdateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _updateTransaction(event.transaction);
      emit(_fetchCurrentState());
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  void _onSetFilter(SetFilter event, Emitter<TransactionState> emit) {
    emit(state.copyWith(filter: event.filter));
  }

  void _onSetDateRange(SetDateRange event, Emitter<TransactionState> emit) {
    emit(state.copyWith(dateRangeStart: event.start, dateRangeEnd: event.end));
  }
}
