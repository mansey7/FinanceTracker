import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:finance_tracker/presentation/bloc/transaction_bloc.dart';
import 'package:finance_tracker/presentation/bloc/transaction_event.dart';
import 'package:finance_tracker/presentation/bloc/theme_cubit.dart';
import 'package:finance_tracker/presentation/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:finance_tracker/data/datasources/transaction_local_datasource.dart';
import 'package:finance_tracker/data/repositories/transaction_repository.dart';
import 'package:finance_tracker/data/local/hive_service.dart';
import 'package:finance_tracker/domain/usecases/add_transaction.dart';
import 'package:finance_tracker/domain/usecases/delete_transaction.dart';
import 'package:finance_tracker/domain/usecases/get_balance.dart';
import 'package:finance_tracker/domain/usecases/get_transactions.dart';
import 'package:finance_tracker/domain/usecases/update_transaction.dart';

void main() {
  testWidgets('App displays Finance Tracker title', (
    WidgetTester tester,
  ) async {
    // Set up SharedPreferences for test.
    SharedPreferences.setMockInitialValues({});
    await HiveService.init();
    final prefs = await SharedPreferences.getInstance();

    final dataSource = TransactionLocalDataSource();
    final repository = TransactionRepositoryImpl(dataSource: dataSource);
    final getTransactions = GetTransactionsUseCase(repository);
    final addTransaction = AddTransactionUseCase(repository);
    final deleteTransaction = DeleteTransactionUseCase(repository);
    final updateTransaction = UpdateTransactionUseCase(repository);
    final getBalance = GetBalanceUseCase(repository);

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<TransactionBloc>(
            create:
                (_) => TransactionBloc(
                  getTransactions: getTransactions,
                  addTransaction: addTransaction,
                  deleteTransaction: deleteTransaction,
                  updateTransaction: updateTransaction,
                  getBalance: getBalance,
                )..add(const LoadTransactions()),
          ),
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(prefs: prefs)),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, mode) {
            return MaterialApp(
              themeMode: mode,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
                useMaterial3: true,
              ),
              home: const HomeScreen(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify the app title is displayed.
    expect(find.text('Finance Tracker'), findsOneWidget);

    // Verify the balance section is present.
    expect(find.text('Current Balance'), findsOneWidget);

    // Verify filter chips are present.
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Expense'), findsOneWidget);
  });
}
