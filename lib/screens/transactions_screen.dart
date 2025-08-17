import 'package:expense_manager/riverpod/provider/transaction_provider.dart';
import 'package:expense_manager/screens/edit_transaction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

final startDateProvider = StateProvider<DateTime?>((ref) => null);
final endDateProvider = StateProvider<DateTime?>((ref) => null);

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  DateTime? _startDate;
  DateTime? _endDate;

  Future<void> _selectDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDateRange:
          (_startDate != null && _endDate != null)
              ? DateTimeRange(start: _startDate!, end: _endDate!)
              : null,
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final transactionStream = ref.watch(transactionStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Transactions")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () => _selectDateRange(context),
                  child: Text(
                    (_startDate != null && _endDate != null)
                        ? 'From: ${DateFormat('dd-MM-yyyy').format(_startDate!)}\nTo: ${DateFormat('dd-MM-yyyy').format(_endDate!)}'
                        : 'Select Date Range',
                    textAlign: TextAlign.center,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _startDate = null;
                      _endDate = null;
                    });
                  },
                  child: const Text("Reset Filter"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: transactionStream.when(
              data: (transactions) {
                List filteredTransactions;
                if (_startDate != null && _endDate != null) {
                  filteredTransactions =
                      transactions.where((tx) {
                        final txDate = tx.date;
                        if (txDate == null) return false;
                        return txDate.isAfter(
                              _startDate!.subtract(const Duration(days: 1)),
                            ) &&
                            txDate.isBefore(
                              _endDate!.add(const Duration(days: 1)),
                            );
                      }).toList();
                } else {
                  filteredTransactions = transactions;
                }

                if (filteredTransactions.isEmpty) {
                  return const Center(child: Text("No transactions found."));
                }

                return ListView.builder(
                  itemCount: filteredTransactions.length,
                  itemBuilder: (context, index) {
                    final transaction = filteredTransactions[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: ListTile(
                        title: Text(transaction.name ?? 'No Title'),
                        subtitle: Text(
                          transaction.date != null
                              ? DateFormat(
                                'dd-MM-yyyy hh:mm a',
                              ).format(transaction.date!)
                              : 'No date',
                        ),
                        trailing: Text(
                          (transaction.amount ?? 0).toStringAsFixed(2),
                          style: TextStyle(
                            color:
                                (transaction.amount ?? 0) >= 0
                                    ? Colors.green
                                    : Colors.red,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      EditTransaction(transaction: transaction),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text(error.toString())),
            ),
          ),
        ],
      ),
    );
  }
}
