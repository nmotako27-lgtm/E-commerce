import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:graduation_project/features/home_page/widgets/custom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFF6055D8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6055D8),
          primary: const Color(0xFF6055D8),
        ),
        useMaterial3: true,
      ),
      // To see the rest of the project, change home to CustomBottomNavBar()
      home: const LoginScreen(),
    );
  }
}
