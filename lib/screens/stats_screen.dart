import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);

    double total = 0;
    for (var e in provider.expenses) {
      total += e.amount;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Statistics")),
      body: Center(
        child: Text(
          "Total Expense: \$${total.toStringAsFixed(2)}",
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
