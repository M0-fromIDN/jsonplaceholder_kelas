import 'package:flutter/material.dart';
import 'pages/home_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JSONPlaceholder API',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF294329),
          surface: const Color(0xFFFFF0D8),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFD8C9B1),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF0D8),
          foregroundColor: Color(0xFF483B38),
          elevation: 0,
        ),
        textTheme: ThemeData.light().textTheme.apply(
              bodyColor: const Color(0xFF483B38),
              displayColor: const Color(0xFF483B38),
            ),
      ),
      home: const HomePages(),
    );
  }
}
