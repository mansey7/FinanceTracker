import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/datasources/transaction_local_datasource.dart';
import 'data/local/hive_service.dart';
import 'data/repositories/transaction_repository.dart';
import 'domain/usecases/add_transaction.dart';
import 'domain/usecases/delete_transaction.dart';
import 'domain/usecases/get_balance.dart';
import 'domain/usecases/get_transactions.dart';
import 'domain/usecases/update_transaction.dart';
import 'presentation/bloc/theme_cubit.dart';
import 'presentation/bloc/transaction_bloc.dart';
import 'presentation/bloc/transaction_event.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();
  final prefs = await SharedPreferences.getInstance();

  final dataSource = TransactionLocalDataSource();
  final repository = TransactionRepositoryImpl(dataSource: dataSource);
  final getTransactions = GetTransactionsUseCase(repository);
  final addTransaction = AddTransactionUseCase(repository);
  final deleteTransaction = DeleteTransactionUseCase(repository);
  final updateTransaction = UpdateTransactionUseCase(repository);
  final getBalance = GetBalanceUseCase(repository);

  runApp(
    MyApp(
      prefs: prefs,
      getTransactions: getTransactions,
      addTransaction: addTransaction,
      deleteTransaction: deleteTransaction,
      updateTransaction: updateTransaction,
      getBalance: getBalance,
    ),
  );
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final GetTransactionsUseCase getTransactions;
  final AddTransactionUseCase addTransaction;
  final DeleteTransactionUseCase deleteTransaction;
  final UpdateTransactionUseCase updateTransaction;
  final GetBalanceUseCase getBalance;

  const MyApp({
    super.key,
    required this.prefs,
    required this.getTransactions,
    required this.addTransaction,
    required this.deleteTransaction,
    required this.updateTransaction,
    required this.getBalance,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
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
            title: 'Finance Tracker',
            debugShowCheckedModeBanner: false,
            themeMode: mode,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
