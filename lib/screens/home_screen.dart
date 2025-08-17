import 'package:expense_manager/riverpod/provider/transaction_provider.dart';
import 'package:expense_manager/screens/edit_transaction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(transactionProvider.notifier).processRecurringTransactions();
  }

  @override
  Widget build(BuildContext context) {
    final transactionStream = ref.watch(transactionStreamProvider);
    final height = MediaQuery.of(context).size.height;
    final verticalSpacing = height * 0.02;

    return transactionStream.when(
      data: (transactions) {
        final totalIncome = transactions
            .where((tx) => (tx.amount ?? 0) > 0)
            .fold(0.0, (prev, tx) => prev + (tx.amount ?? 0));

        final totalExpense = transactions
            .where((tx) => (tx.amount ?? 0) < 0)
            .fold(0.0, (prev, tx) => prev + (tx.amount ?? 0));

        final balance = totalIncome + totalExpense;

        final last10Transactions =
            transactions.length > 10
                ? transactions.sublist(transactions.length - 10)
                : transactions;

        return Column(
          children: [
            const SizedBox(height: 10),
            Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.grey.shade300, width: 1.5),
              ),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Total Balance",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      balance.toStringAsFixed(2),
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: balance >= 0 ? Colors.green : Colors.red,
                      ),
                    ),
                    const Divider(height: 24, thickness: 1.2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildIncomeExpenseColumn(
                          "Income",
                          totalIncome,
                          Colors.green,
                        ),
                        _buildIncomeExpenseColumn(
                          "Expense",
                          totalExpense,
                          Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: verticalSpacing),
            Text(
              "Recent transactions",
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: verticalSpacing),
            Expanded(
              child:
                  last10Transactions.isEmpty
                      ? Center(child: Text("No transactions yet"))
                      : ListView.builder(
                        itemCount: last10Transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = last10Transactions[index];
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
                                        (context) => EditTransaction(
                                          transaction: transaction,
                                        ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
            ),
          ],
        );
      },
      error: (error, _) => Center(child: Text("Error: $error")),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildIncomeExpenseColumn(String label, double amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 15)),
        Text(
          amount.toStringAsFixed(2),
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: color,
          ),
        ),
      ],
    );
  }
}
