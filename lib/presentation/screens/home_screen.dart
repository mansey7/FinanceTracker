import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/transaction.dart';
import '../bloc/theme_cubit.dart';
import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_event.dart';
import '../bloc/transaction_state.dart';
import '../widgets/add_transaction_dialog.dart';
import '../widgets/spending_chart.dart';
import '../widgets/transaction_list_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      symbol: '\$',
      decimalDigits: 0,
    );

    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (context, transactionState) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Finance Tracker'),
            actions: [
              IconButton(
                icon: const Icon(Icons.brightness_6),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                tooltip: 'Toggle theme',
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Balance Card
                Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        const Text(
                          'Current Balance',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          currencyFormat.format(transactionState.balance),
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: transactionState.balance >= 0
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Filter Chips
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected:
                            transactionState.filter == TransactionFilter.all,
                        onSelected: (_) => context.read<TransactionBloc>().add(
                          const SetFilter(TransactionFilter.all),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Income'),
                        selected:
                            transactionState.filter == TransactionFilter.income,
                        onSelected: (_) => context.read<TransactionBloc>().add(
                          const SetFilter(TransactionFilter.income),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Expense'),
                        selected:
                            transactionState.filter ==
                            TransactionFilter.expense,
                        onSelected: (_) => context.read<TransactionBloc>().add(
                          const SetFilter(TransactionFilter.expense),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                // Date range filter
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.date_range, size: 18),
                          label: Text(
                            transactionState.dateRangeStart != null
                                ? '${DateFormat('MM/dd').format(transactionState.dateRangeStart!)} - ${DateFormat('MM/dd').format(transactionState.dateRangeEnd!)}'
                                : 'Date range',
                          ),
                          onPressed: () => _pickDateRange(context),
                        ),
                      ),
                      if (transactionState.dateRangeStart != null)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () => context.read<TransactionBloc>().add(
                            const SetDateRange(),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                SpendingChart(
                  transactions: transactionState.filteredTransactions,
                  transactionFilter: transactionState.filter,
                ),

                const SizedBox(height: 8),

                // Transaction List
                transactionState.filteredTransactions.isEmpty
                    ? const Center(child: Text('No transactions yet'))
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: transactionState.filteredTransactions.length,
                        itemBuilder: (context, index) {
                          if (transactionState.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          final transaction =
                              transactionState.filteredTransactions[index];
                          return TransactionListItem(
                            transaction: transaction,
                            onDelete: () => context.read<TransactionBloc>().add(
                              DeleteTransaction(transaction.id),
                            ),
                            onEdit: () => _showEditTransactionDialog(
                              context,
                              transaction,
                            ),
                          );
                        },
                      ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddTransactionDialog(context),
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  void _showAddTransactionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AddTransactionDialog(
        onSubmit: (amount, category, type, date, notes) {
          context.read<TransactionBloc>().add(
            AddTransaction(
              amount: amount,
              category: category,
              type: type,
              date: date,
              notes: notes,
            ),
          );
        },
      ),
    );
  }

  void _pickDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && context.mounted) {
      context.read<TransactionBloc>().add(
        SetDateRange(start: picked.start, end: picked.end),
      );
    }
  }

  void _showEditTransactionDialog(
    BuildContext context,
    Transaction transaction,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AddTransactionDialog(
        existing: transaction,
        onSubmit: (amount, category, type, date, notes) {
          final updated = Transaction(
            id: transaction.id,
            amount: amount,
            category: category,
            type: type,
            date: date,
            notes: notes,
          );
          context.read<TransactionBloc>().add(UpdateTransaction(updated));
        },
      ),
    );
  }
}
