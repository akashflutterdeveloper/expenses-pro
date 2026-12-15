import 'package:flutter/material.dart';
import 'package:expense_pro/screens/splash/splash_screen.dart';

void main() {
  runApp(ExpenseProApp());
}

class ExpenseProApp extends StatelessWidget {
  const ExpenseProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ExpensePro",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Color(0xFF1759D1),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: SplashScreen(),
    );
  }
}
