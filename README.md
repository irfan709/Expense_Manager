# 💰 Expense Manager App

A Flutter-based personal finance tracker that allows users to manage their income and expenses. The app stores transactions locally using **Isar**, leverages **Riverpod** for state management, and provides beautiful visual insights with **fl_chart**.

---

## 🧭 Features

- 📥 **Add Incomes & Expenses**
- 📊 **Visual Stats using Pie Charts**
- 📁 **Transaction Categories**
- 🔁 **Recurring Transactions**
- 🔍 **Filter by Date Range**
- 📝 **Edit/Delete Transactions**
- 🔐 **Offline First with Isar DB**

---

## 🚀 Installation

Follow the steps below to run the app locally:

### 📦 Prerequisites

- ✅ Flutter SDK (3.10 or above recommended)
- ✅ Dart SDK
- ✅ Android Studio or VS Code
- ✅ Emulator or physical device

### 🛠️ Steps

# 1. Clone the repository
- git clone https://github.com/your-username/expense_manager.git
- cd expense_manager

# 2. Install dependencies
- flutter pub get

# 3. Generate necessary files (Isar collections, adapters, etc.)
- flutter pub run build_runner build --delete-conflicting-outputs

# 4. Run the app
- flutter run


## 🖼️ UI Overview

### 🏠 Home Screen
- Displays:
  - ✅ Total balance
  - 🟢 Total income
  - 🔴 Total expense
  - 🧾 Last 10 transactions
- Tapping a transaction opens the **Edit Transaction** screen.

### 📆 Transactions Screen
- Shows the list of all transactions.
- Filter transactions by **date range**.
- Tap on a transaction to edit.
- Reset filter to view all.

### 📊 Stats Screen
- Pie chart representing **Income vs Expense**.
- Breakdown of **category-wise totals**.
- Displays % distribution and total values.

---

## 🛠️ How to Use

### ➕ Add or Edit Transaction
- Fill in:
  - Name
  - Amount (positive for income, negative for expense)
  - Category (e.g., Food, Salary, Bills)
  - Note (optional)
  - Recurring option
- Save the transaction to store it in the database.

### 🔄 Recurring Transactions
- Automatically processes recurring transactions every time app is launched.
- Recurring transactions are copied to the current date and updated with a new recurrence date (30-day interval).

### 🔎 Date Range Filter
- Use the date range picker on the **Transactions** screen.
- Select a start and end date to filter transactions.
- Tap "Reset Filter" to clear the selection.

---

## 🧩 Dependencies

| Package              | Purpose                          |
|----------------------|----------------------------------|
| `flutter_riverpod`   | State management                 |
| `isar`               | Local NoSQL database             |
| `fl_chart`           | Charts and graphs                |
| `google_fonts`       | Custom fonts                     |
| `intl`               | Date formatting                  |

---

## 📂 Project Structure

```bash
lib/
├── models/
│   └── transaction_model.dart
├── database/
│   └── transaction_database.dart
├── riverpod/
│   ├── provider/
│   │   └── transaction_provider.dart
│   └── state/
│       └── transaction_state.dart
├── screens/
│   ├── home_screen.dart
│   ├── transactions_screen.dart
│   ├── stats_screen.dart
│   └── edit_transaction.dart
└── utils/
    └── app_utils.dart
