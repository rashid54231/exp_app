import '../models/expense_model.dart';

class DatabaseService {
  final List<Expense> _expenses = [];

  List<Expense> getExpenses() => _expenses;

  void addExpense(Expense expense) {
    _expenses.add(expense);
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
  }
}
