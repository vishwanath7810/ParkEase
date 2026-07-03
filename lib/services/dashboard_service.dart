import 'package:flutter/material.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/dashboard/user_dashboard_screen.dart';


class DashboardScreen extends StatelessWidget {
  final String role;

  const DashboardScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return role == "admin"
        ? const AdminDashboardScreen()
        : const UserDashboardScreen();
  }
}