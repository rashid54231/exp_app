import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/expense_provider.dart';
import 'screens/home_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ExpenseProvider(),
      child: const ExpApp(),
    ),
  );
}

class ExpApp extends StatelessWidget {
  const ExpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense App',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(), // ✅ This opens HomeScreen first
    );
  }
}
