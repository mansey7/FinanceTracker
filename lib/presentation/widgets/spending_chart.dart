import 'package:finance_tracker/presentation/bloc/transaction_state.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/transaction.dart';

class SpendingChart extends StatelessWidget {
  final List<Transaction> transactions;
  final TransactionFilter transactionFilter;

  const SpendingChart({
    super.key,
    required this.transactions,
    required this.transactionFilter,
  });

  static const _chartColors = [
    Color(0xFFe57373),
    Color(0xFF64b5f6),
    Color(0xFFffb74d),
    Color(0xFF81c784),
    Color(0xFFba68c8),
    Color(0xFF4dd0e1),
    Color(0xFFf06292),
    Color(0xFFaed581),
  ];

  @override
  Widget build(BuildContext context) {
    final expenses = transactions
        .where((t) => t.type == TransactionType.expense)
        .toList();

    if (expenses.isEmpty) return const SizedBox.shrink();

    final fmt = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    final Map<String, int> byCategory = {};
    for (final t in expenses) {
      byCategory[t.category] = (byCategory[t.category] ?? 0) + t.amount;
    }

    final entries = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = entries.fold<int>(0, (s, e) => s + e.value);

    final totalIncome = transactions
        .where((t) => t.type == TransactionType.income)
        .fold<int>(0, (s, t) => s + t.amount);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                transactionFilter == TransactionFilter.all
                    ? Expanded(
                        child: _summaryTile(
                          'Total Income',
                          fmt.format(totalIncome),
                          Colors.green,
                        ),
                      )
                    : const SizedBox.shrink(),
                transactionFilter == TransactionFilter.all
                    ? const SizedBox(width: 12)
                    : const SizedBox.shrink(),
                Expanded(
                  child: _summaryTile(
                    'Expenses',
                    fmt.format(total),
                    Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Spending by Category',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 170,
              child: Row(
                children: [
                  Expanded(
                    child: PieChart(
                      PieChartData(
                        sections: List.generate(entries.length, (i) {
                          final pct = entries[i].value / total * 100;
                          return PieChartSectionData(
                            value: entries[i].value.toDouble(),
                            color: _chartColors[i % _chartColors.length],
                            title: '${pct.toStringAsFixed(1)}%',
                            radius: 52,
                            titleStyle: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }),
                        sectionsSpace: 2,
                        centerSpaceRadius: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(entries.length, (i) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: _chartColors[i % _chartColors.length],
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  '${entries[i].key}  ${fmt.format(entries[i].value)}',
                                  style: const TextStyle(fontSize: 12),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryTile(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
