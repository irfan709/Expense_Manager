import 'package:isar/isar.dart';

import '../utils/app_utils.dart';

part 'transaction_model.g.dart';

@collection
class TransactionModel {
  Id id = Isar.autoIncrement;

  @Index()
  String? name;

  @Index()
  double? amount;

  @enumerated
  late TransactionType type;

  @enumerated
  late TransactionCategory category;
  String? note;

  @Index()
  DateTime? date;
  bool? isRecurring;

  @Index()
  DateTime? recurringDate;
}
