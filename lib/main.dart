import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const UniServeApp());
}

class UniServeApp extends StatelessWidget {
  const UniServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UniServe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: false,
        scaffoldBackgroundColor: const Color(0xfff4f7fb),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff1976d2),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff1976d2),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ),
      home: const LoginPage(),
    );
  }
}
