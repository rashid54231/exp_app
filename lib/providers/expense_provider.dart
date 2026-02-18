import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/database_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();

  List<Expense> get expenses => _db.getExpenses();

  void addExpense(Expense expense) {
    _db.addExpense(expense);
    notifyListeners();
  }

  void deleteExpense(String id) {
    _db.deleteExpense(id);
    notifyListeners();
  }
}
