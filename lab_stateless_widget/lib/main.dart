import 'package:flutter/material.dart';
import 'package:lab_stateless_widget/screens/dashboard_screen.dart';
import 'package:lab_stateless_widget/screens/profile_card_lab.dart';
import 'package:lab_stateless_widget/screens/business_card_lab.dart';
import 'package:lab_stateless_widget/screens/product_display_lab.dart';
import 'package:lab_stateless_widget/screens/counter_lab.dart';
import 'package:lab_stateless_widget/screens/color_changer_lab.dart';
import 'package:lab_stateless_widget/screens/student_form_lab.dart';
import 'package:lab_stateless_widget/screens/coffee_shop_lab.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Labs',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // Default to dark mode for a sleek look
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
          primary: const Color(0xFF6366F1),
          secondary: const Color(0xFFF59E0B),
          surface: const Color(0xFF1E293B),
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E293B),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6366F1),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        textTheme: const TextTheme(
          displayMedium: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold, color: Colors.white),
          titleLarge: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(fontFamily: 'Roboto', color: Color(0xFF94A3B8)),
          bodyMedium: TextStyle(fontFamily: 'Roboto', color: Color(0xFF64748B)),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/profile_card': (context) => const ProfileCardLab(),
        '/business_card': (context) => const BusinessCardLab(),
        '/product_display': (context) => const ProductDisplayLab(),
        '/counter': (context) => const CounterLab(),
        '/color_changer': (context) => const ColorChangerLab(),
        '/student_form': (context) => const StudentFormLab(),
        '/coffee_shop': (context) => const CoffeeShopLab(),
      },
    );
  }
}
