// ============================================================
// 🛠️ Admin App — Separate Entry Point
// ============================================================
// Run this file to launch the Admin Panel:
//   flutter run -t lib/main_admin.dart
// ============================================================

import 'package:flutter/material.dart';
import 'screens/admin_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevEvents Admin',
      theme: AppTheme.darkTheme,
      home: const AdminScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
