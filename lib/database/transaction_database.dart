import 'package:expense_manager/models/transaction_model.dart';
import 'package:isar/isar.dart';

class TransactionDatabase {
  final Isar _isar;

  TransactionDatabase({required Isar isar}) : _isar = isar;

  Stream<List<TransactionModel>> showTransactions() {
    return _isar.transactionModels.where().sortByDateDesc().watch(
      fireImmediately: true,
    );
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      await _isar.writeTxn(() => _isar.transactionModels.put(transaction));
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    try {
      await _isar.writeTxn(() => _isar.transactionModels.put(transaction));
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteTransaction(int id) async {
    try {
      await _isar.writeTxn(() => _isar.transactionModels.delete(id));
    } catch (e) {
      rethrow;
    }
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    return _isar.transactionModels.where().findAll();
  }
}
