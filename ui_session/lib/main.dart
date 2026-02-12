// ============================================================
// 📱 DevEvents Pro — Workshop Session: UI Development
// ============================================================
// This is the UI-only version of the app.
// All data is hardcoded (mock data) — no backend needed!
// Focus: Building beautiful Flutter UIs.
// ============================================================

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevEvents Pro',
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
