import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:finance_tracker/domain/entities/transaction.dart';
import 'package:finance_tracker/domain/repositories/transaction_repository.dart';
import 'package:finance_tracker/domain/usecases/add_transaction.dart';
import 'package:finance_tracker/domain/usecases/delete_transaction.dart';
import 'package:finance_tracker/domain/usecases/get_balance.dart';
import 'package:finance_tracker/domain/usecases/get_transactions.dart';
import 'package:finance_tracker/domain/usecases/update_transaction.dart';
import 'package:finance_tracker/presentation/bloc/transaction_bloc.dart';
import 'package:finance_tracker/presentation/bloc/transaction_event.dart';
import 'package:finance_tracker/presentation/bloc/transaction_state.dart';

class MockRepository extends Mock implements TransactionRepository {}

void main() {
  late MockRepository repo;
  late TransactionBloc bloc;

  final testDate = DateTime(2025, 1, 15);
  final testTransaction = Transaction(
    id: '1',
    amount: 50,
    category: 'Food',
    type: TransactionType.expense,
    date: testDate,
  );

  setUp(() {
    repo = MockRepository();
    when(() => repo.getAllTransactions()).thenReturn([]);
    when(() => repo.calculateBalance()).thenReturn(0);

    bloc = TransactionBloc(
      getTransactions: GetTransactionsUseCase(repo),
      addTransaction: AddTransactionUseCase(repo),
      deleteTransaction: DeleteTransactionUseCase(repo),
      updateTransaction: UpdateTransactionUseCase(repo),
      getBalance: GetBalanceUseCase(repo),
    );
  });

  tearDown(() => bloc.close());

  setUpAll(() {
    registerFallbackValue(testTransaction);
  });

  group('LoadTransactions', () {
    blocTest<TransactionBloc, TransactionState>(
      'emits loaded state with transactions',
      setUp: () {
        when(() => repo.getAllTransactions()).thenReturn([testTransaction]);
        when(() => repo.calculateBalance()).thenReturn(-50);
      },
      build: () => bloc,
      act: (b) => b.add(const LoadTransactions()),
      expect: () => [
        TransactionState(transactions: [testTransaction], balance: -50),
      ],
    );

    blocTest<TransactionBloc, TransactionState>(
      'emits empty state when no transactions',
      build: () => bloc,
      act: (b) => b.add(const LoadTransactions()),
      expect: () => [const TransactionState()],
    );
  });

  group('AddTransaction', () {
    blocTest<TransactionBloc, TransactionState>(
      'adds transaction and refreshes state',
      setUp: () {
        when(() => repo.addTransaction(any())).thenAnswer((_) async {});
        when(() => repo.getAllTransactions()).thenReturn([testTransaction]);
        when(() => repo.calculateBalance()).thenReturn(-50);
      },
      build: () => bloc,
      act: (b) => b.add(
        AddTransaction(
          amount: 50,
          category: 'Food',
          type: TransactionType.expense,
          date: testDate,
        ),
      ),
      verify: (_) {
        verify(() => repo.addTransaction(any())).called(1);
      },
    );
  });

  group('DeleteTransaction', () {
    blocTest<TransactionBloc, TransactionState>(
      'deletes transaction and refreshes state',
      setUp: () {
        when(() => repo.deleteTransaction('1')).thenAnswer((_) async {});
      },
      build: () => bloc,
      act: (b) => b.add(const DeleteTransaction('1')),
      verify: (_) {
        verify(() => repo.deleteTransaction('1')).called(1);
      },
    );
  });

  group('SetFilter', () {
    final income = Transaction(
      id: '2',
      amount: 100,
      category: 'Salary',
      type: TransactionType.income,
      date: testDate,
    );

    blocTest<TransactionBloc, TransactionState>(
      'filters to income only',
      setUp: () {
        when(
          () => repo.getAllTransactions(),
        ).thenReturn([testTransaction, income]);
        when(() => repo.calculateBalance()).thenReturn(50);
      },
      build: () => bloc,
      seed: () => TransactionState(
        transactions: [testTransaction, income],
        balance: 50,
      ),
      act: (b) => b.add(const SetFilter(TransactionFilter.income)),
      expect: () => [
        TransactionState(
          transactions: [testTransaction, income],
          balance: 50,
          filter: TransactionFilter.income,
        ),
      ],
    );

    blocTest<TransactionBloc, TransactionState>(
      'filters to expense only',
      seed: () => TransactionState(
        transactions: [testTransaction, income],
        balance: 50,
      ),
      build: () => bloc,
      act: (b) => b.add(const SetFilter(TransactionFilter.expense)),
      expect: () => [
        TransactionState(
          transactions: [testTransaction, income],
          balance: 50,
          filter: TransactionFilter.expense,
        ),
      ],
    );
  });
}
