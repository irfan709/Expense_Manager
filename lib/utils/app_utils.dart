import 'package:flutter/material.dart';

enum TransactionType { income, expense }

extension TransactionTypeExtension on TransactionType {
  String get label {
    switch (this) {
      case TransactionType.income:
        return "Income";
      case TransactionType.expense:
        return "Expense";
    }
  }

  Color get color {
    switch (this) {
      case TransactionType.income:
        return Colors.green;
      case TransactionType.expense:
        return Colors.red;
    }
  }
}

enum TransactionCategory {
  salary,
  business,
  freelance,
  investment,
  rentalIncome,
  interest,
  dividends,
  gift,
  refund,
  bonus,
  reimbursement,
  groceries,
  rent,
  utilities,
  transport,
  fuel,
  dining,
  entertainment,
  shopping,
  healthcare,
  insurance,
  subscriptions,
  loanPayment,
  education,
  phoneBill,
  internet,
  charity,
  travel,
  personalCare,
  pets,
  taxes,
  fees,
  emergency,
  homeMaintenance,
  kids,
  savings,
  others,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get label {
    switch (this) {
      case TransactionCategory.salary:
        return "Salary";
      case TransactionCategory.business:
        return "Business";
      case TransactionCategory.freelance:
        return "Freelance";
      case TransactionCategory.investment:
        return "Investment";
      case TransactionCategory.rentalIncome:
        return "Rental Income";
      case TransactionCategory.interest:
        return "Interest";
      case TransactionCategory.dividends:
        return "Dividends";
      case TransactionCategory.gift:
        return "Gift";
      case TransactionCategory.refund:
        return "Refund";
      case TransactionCategory.bonus:
        return "Bonus";
      case TransactionCategory.reimbursement:
        return "Reimbursement";
      case TransactionCategory.groceries:
        return "Groceries";
      case TransactionCategory.rent:
        return "Rent";
      case TransactionCategory.utilities:
        return "Utilities";
      case TransactionCategory.transport:
        return "Transport";
      case TransactionCategory.fuel:
        return "Fuel";
      case TransactionCategory.dining:
        return "Dining";
      case TransactionCategory.entertainment:
        return "Entertainment";
      case TransactionCategory.shopping:
        return "Shopping";
      case TransactionCategory.healthcare:
        return "Healthcare";
      case TransactionCategory.insurance:
        return "Insurance";
      case TransactionCategory.subscriptions:
        return "Subscriptions";
      case TransactionCategory.loanPayment:
        return "Loan Payment";
      case TransactionCategory.education:
        return "Education";
      case TransactionCategory.phoneBill:
        return "Phone Bill";
      case TransactionCategory.internet:
        return "Internet";
      case TransactionCategory.charity:
        return "Charity";
      case TransactionCategory.travel:
        return "Travel";
      case TransactionCategory.personalCare:
        return "Personal Care";
      case TransactionCategory.pets:
        return "Pets";
      case TransactionCategory.taxes:
        return "Taxes";
      case TransactionCategory.fees:
        return "Fees";
      case TransactionCategory.emergency:
        return "Emergency";
      case TransactionCategory.homeMaintenance:
        return "Home Maintenance";
      case TransactionCategory.kids:
        return "Kids";
      case TransactionCategory.savings:
        return "Savings";
      case TransactionCategory.others:
        return "Others";
    }
  }
}
