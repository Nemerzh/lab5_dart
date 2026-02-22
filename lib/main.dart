import 'package:flutter/material.dart';

import 'calculator_screen.dart';

void main() {
  runApp(const Pw5App());
}

class Pw5App extends StatelessWidget {
  const Pw5App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PW5 Розрахунок',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}
