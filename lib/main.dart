import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyGradesApp());
}

class MyGradesApp extends StatelessWidget {
  const MyGradesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Grades App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 72, 154, 205),
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16),
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
      ),

      home: const HomeScreen(),
    );
  }
}
