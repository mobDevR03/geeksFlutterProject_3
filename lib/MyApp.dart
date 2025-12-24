import 'package:flutter/material.dart';
import 'package:flutter_application_4/CalculatorScreen.dart';

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 10, 60, 102),
          foregroundColor: Colors.white60,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(100, 50, 80, 90)
      ),
    );
  }
}

