import 'package:expense_manager/riverpod/provider/transaction_provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/app_utils.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsStream = ref.watch(transactionStreamProvider);

    return transactionsStream.when(
      data: (transactions) {
        final totalIncome = transactions
            .where((tx) => (tx.amount ?? 0) > 0)
            .fold(0.0, (sum, tx) => sum + (tx.amount ?? 0));

        final totalExpense = transactions
            .where((tx) => (tx.amount ?? 0) < 0)
            .fold(0.0, (sum, tx) => sum + (tx.amount ?? 0));

        final total = totalIncome + totalExpense.abs();

        if (total == 0) {
          return const Center(child: Text("No income or expenses to show"));
        }

        final incomePercentage = (totalIncome / total) * 100;
        final expensePercentage = (totalExpense.abs() / total) * 100;

        final Map<TransactionCategory, double> categoryTotals = {};
        for (var tx in transactions) {
          final category = tx.category;
          final amount = tx.amount ?? 0;
          categoryTotals[category] = (categoryTotals[category] ?? 0) + amount;
        }
        final categorySummaryList = categoryTotals.entries.toList();

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                ),
                elevation: 5,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: [
                        PieChartSectionData(
                          color: Colors.green,
                          value: incomePercentage,
                          showTitle: true,
                          title: '${incomePercentage.toStringAsFixed(1)}%',
                          radius: 60,
                        ),
                        PieChartSectionData(
                          color: Colors.red,
                          value: expensePercentage,
                          showTitle: true,
                          title: '${expensePercentage.toStringAsFixed(1)}%',
                          radius: 60,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLegend(color: Colors.green, label: "Income"),
                  const SizedBox(width: 20),
                  _buildLegend(color: Colors.red, label: "Expense"),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child:
                    categorySummaryList.isEmpty
                        ? const Center(child: Text("No data available"))
                        : ListView.builder(
                          itemCount: categorySummaryList.length,
                          itemBuilder: (context, index) {
                            final categoryEntry = categorySummaryList[index];
                            final categoryName = categoryEntry.key;
                            final totalAmount = categoryEntry.value;

                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                title: Text(categoryName.label),
                                trailing: Text(
                                  totalAmount.toStringAsFixed(2),
                                  style: TextStyle(
                                    color:
                                        totalAmount >= 0
                                            ? Colors.green
                                            : Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
              ),
            ],
          ),
        );
      },
      error: (error, _) => Center(child: Text("Error: $error")),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildLegend({required Color color, required String label}) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
