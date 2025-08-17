import 'package:expense_manager/models/transaction_model.dart';
import 'package:expense_manager/riverpod/provider/transaction_provider.dart';
import 'package:expense_manager/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class EditTransaction extends ConsumerStatefulWidget {
  final TransactionModel? transaction;

  const EditTransaction({super.key, this.transaction});

  @override
  ConsumerState<EditTransaction> createState() => _EditTransactionState();
}

class _EditTransactionState extends ConsumerState<EditTransaction> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;
  String selectedType = "income";
  String? _category;
  bool _isRecurring = false;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.transaction?.name ?? '',
    );
    _amountController = TextEditingController(
      text:
          widget.transaction?.amount != null
              ? widget.transaction!.amount.toString()
              : '',
    );
    _noteController = TextEditingController(
      text: widget.transaction?.note ?? '',
    );

    if (widget.transaction != null) {
      selectedType =
          widget.transaction!.type == TransactionType.income
              ? "income"
              : "expense";
      _category = widget.transaction!.category.label;
      _isRecurring = widget.transaction!.isRecurring ?? false;
      _selectedDate = widget.transaction!.recurringDate ?? DateTime.now();
    } else {
      _category = TransactionCategory.others.label;
      _selectedDate = DateTime.now();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveTransaction() async {
    final name = _nameController.text.trim();
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText) ?? 0;
    final finalAmount =
        selectedType == "expense" ? -amount.abs() : amount.abs();
    final note = _noteController.text.trim();

    if (name.isEmpty || amountText.isEmpty || amount == 0) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all required fields with valid data."),
        ),
      );
      return;
    }

    final selectedCategory = TransactionCategory.values.firstWhere(
      (cat) => cat.label == _category,
      orElse: () => TransactionCategory.others,
    );

    final transactionType =
        selectedType == "income"
            ? TransactionType.income
            : TransactionType.expense;

    if (!mounted) return;

    if (widget.transaction == null) {
      final transactionModel =
          TransactionModel()
            ..name = name
            ..amount = finalAmount
            ..type = transactionType
            ..category = selectedCategory
            ..note = note
            ..date = widget.transaction?.date ?? DateTime.now()
            ..isRecurring = _isRecurring
            ..recurringDate = _isRecurring ? _selectedDate : null;

      await ref
          .read(transactionProvider.notifier)
          .addTransaction(transactionModel);
    } else {
      final transactionModel =
          TransactionModel()
            ..id = widget.transaction!.id
            ..name = name
            ..amount = finalAmount
            ..type = transactionType
            ..category = selectedCategory
            ..note = note
            ..date = widget.transaction?.date ?? DateTime.now()
            ..isRecurring = _isRecurring
            ..recurringDate = _isRecurring ? _selectedDate : null;

      await ref
          .read(transactionProvider.notifier)
          .updateTransaction(transactionModel);
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final verticalSpacing = size.height * 0.02;
    final horizontalSpacing = size.width * 0.8;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.transaction != null ? "Edit Transaction" : "Add Transaction",
          style: GoogleFonts.roboto(),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: verticalSpacing),
                SegmentedButton<String>(
                  multiSelectionEnabled: false,
                  showSelectedIcon: true,
                  emptySelectionAllowed: false,
                  selectedIcon: const Icon(Icons.done),
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(
                      value: "income",
                      label: Text("Income"),
                    ),
                    ButtonSegment<String>(
                      value: "expense",
                      label: Text("Expense"),
                    ),
                  ],
                  selected: <String>{selectedType},
                  onSelectionChanged: (Set<String> newSelection) {
                    setState(() {
                      selectedType = newSelection.first;
                    });
                  },
                ),
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Name",
                    ),
                  ),
                ),
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  child: TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Amount",
                    ),
                  ),
                ),
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  child: DropdownButtonFormField<String>(
                    value: _category,
                    decoration: const InputDecoration(
                      labelText: "Category",
                      border: OutlineInputBorder(),
                    ),
                    items:
                        TransactionCategory.values
                            .map(
                              (category) => DropdownMenuItem<String>(
                                value: category.label,
                                child: Text(category.label),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      setState(() {
                        _category = value ?? TransactionCategory.others.label;
                      });
                    },
                  ),
                ),
                SizedBox(height: verticalSpacing),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                  child: SwitchListTile(
                    value: _isRecurring,
                    title: const Text("Recurring"),
                    onChanged: (value) {
                      setState(() {
                        _isRecurring = value;
                      });
                    },
                  ),
                ),
                if (_isRecurring) ...[
                  SizedBox(height: verticalSpacing),
                  ListTile(
                    title: const Text("Pick a date for next transaction"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.repeat),
                        Text(
                          DateFormat(
                            'dd-MM-yyyy hh:mm a',
                          ).format(_selectedDate),
                        ),
                      ],
                    ),
                    onTap: _pickDate,
                  ),
                ],
                SizedBox(height: verticalSpacing),
                SizedBox(
                  width: horizontalSpacing,
                  height: size.height * 0.25,
                  child: TextField(
                    controller: _noteController,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Note",
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        width: horizontalSpacing,
        height: 40,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor:
                selectedType == "income" ? Colors.blue : Colors.red,
          ),
          onPressed: _saveTransaction,
          child: const Text("Save"),
        ),
      ),
    );
  }
}
