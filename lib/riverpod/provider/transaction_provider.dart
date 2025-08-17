import 'package:expense_manager/database/transaction_database.dart';
import 'package:expense_manager/models/transaction_model.dart';
import 'package:expense_manager/riverpod/state/transaction_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../main.dart';

class TransactionNotifier extends StateNotifier<TransactionState> {
  final TransactionDatabase database;

  TransactionNotifier({required this.database})
    : super(TransactionState.initial());

  Stream<List<TransactionModel>> showTransactions() {
    return database.showTransactions();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    state = state.copyWith(isLoading: true, isSuccess: false, error: '');
    try {
      await database.addTransaction(transaction);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    state = state.copyWith(isLoading: true, isSuccess: false, error: '');
    try {
      await database.updateTransaction(transaction);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteTransaction(int id) async {
    state = state.copyWith(isLoading: true, isSuccess: false, error: '');
    try {
      await database.deleteTransaction(id);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isSuccess: false,
        error: e.toString(),
      );
    }
  }

  Future<void> processRecurringTransactions() async {
    final allTransactions = await database.getAllTransactions();
    final now = DateTime.now();

    for (final transaction in allTransactions) {
      if (transaction.isRecurring == true &&
          transaction.recurringDate != null) {
        final recurringDate = transaction.recurringDate!;
        final difference = now.difference(recurringDate).inDays;

        if (difference >= 0) {
          final nextRecurringDate = recurringDate.add(const Duration(days: 30));

          final newTransaction =
              TransactionModel()
                ..name = transaction.name
                ..amount = transaction.amount
                ..type = transaction.type
                ..category = transaction.category
                ..note = transaction.note
                ..isRecurring = true
                ..date = now
                ..recurringDate = nextRecurringDate;

          await database.addTransaction(newTransaction);

          transaction.recurringDate = nextRecurringDate;
          await database.updateTransaction(transaction);
        }
      }
    }
  }
}

final transactionDatabaseProvider = Provider.autoDispose<TransactionDatabase>((
  ref,
) {
  return TransactionDatabase(isar: isar);
});

final transactionProvider =
    StateNotifierProvider<TransactionNotifier, TransactionState>((ref) {
      final database = ref.watch(transactionDatabaseProvider);
      return TransactionNotifier(database: database);
    });

final transactionStreamProvider =
    StreamProvider.autoDispose<List<TransactionModel>>((ref) {
      final notifier = ref.read(transactionProvider.notifier);
      return notifier.showTransactions();
    });
