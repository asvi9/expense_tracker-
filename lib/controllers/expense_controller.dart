import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';

class ExpenseController extends StateNotifier<List<Expense>> {
  ExpenseController() : super([
    Expense(
      id: '1',
      title: 'Flutter Dev',
      amount: 9.99,
      date: DateTime(2025, 9, 14),
      category: ExpenseCategory.work,
    ),
    Expense(
      id: '2',
      title: 'cinema',
      amount: 19.99,
      date: DateTime(2025, 9, 14),
      category: ExpenseCategory.leisure,
    ),
  ]);

  void addExpense(Expense expense) {
    state = [...state, expense];
  }

  void deleteExpense(String id) {
    state = state.where((expense) => expense.id != id).toList();
  }

  void updateExpense(Expense updatedExpense) {
    state = state.map((expense) {
      return expense.id == updatedExpense.id ? updatedExpense : expense;
    }).toList();
  }

  List<Expense> getExpensesByCategory(ExpenseCategory category) {
    return state.where((expense) => expense.category == category).toList();
  }

  double getTotalAmount() {
    return state.fold(0, (sum, expense) => sum + expense.amount);
  }

  double getAmountByCategory(ExpenseCategory category) {
    return state
        .where((expense) => expense.category == category)
        .fold(0, (sum, expense) => sum + expense.amount);
  }

  Map<ExpenseCategory, double> getCategoryAmounts() {
    final Map<ExpenseCategory, double> amounts = {};
    for (final category in ExpenseCategory.values) {
      amounts[category] = getAmountByCategory(category);
    }
    return amounts;
  }

  List<Expense> getRecentExpenses([int count = 5]) {
    final sorted = List<Expense>.from(state)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(count).toList();
  }
}

final expenseControllerProvider =
StateNotifierProvider<ExpenseController, List<Expense>>(
      (ref) => ExpenseController(),
);