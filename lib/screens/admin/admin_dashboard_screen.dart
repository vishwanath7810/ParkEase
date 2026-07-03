import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:parkease/screens/admin/manage_bookings_screen.dart';
import 'package:parkease/screens/admin/manage_payments_screen.dart';
import 'package:parkease/screens/admin/manage_users_screen.dart';
import 'package:parkease/screens/vehicle/vehicle_logs_screen.dart';

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import '../../services/session_service.dart';
import '../auth/login_screen.dart';

class AdminDashboardScreen
    extends StatefulWidget {

  const AdminDashboardScreen({
    super.key,
  });

  @override
  State<AdminDashboardScreen>
  createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState
    extends State<
        AdminDashboardScreen> {

  Map<String, dynamic>? data;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  Future<void>
  loadDashboard() async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/admin/dashboard",
      ),
    );

    setState(() {
      data = jsonDecode(
        response.body,
      );

      loading = false;
    });
  }

  Widget card(
      String title,
      String value,
      IconData icon) {

    return Container(
      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color:
        Colors.white.withValues(
          alpha: 0.12,
        ),

        borderRadius:
        BorderRadius.circular(
            20),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color:
            Colors.white,
            size: 34,
          ),

          const SizedBox(
              height: 10),

          Text(
            value,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontSize:
              22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          Text(
            title,
            style:
            const TextStyle(
              color:
              Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroundStart,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await SessionService.logout();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                    (route) => false,
              );
            },
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.backgroundStart,
              AppColors.backgroundEnd,
            ],
          ),
        ),

        child: SafeArea(
          child: loading
              ? const Center(
            child: CircularProgressIndicator(),
          )
              : Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    children: [

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const ManageUsersScreen(),
                            ),
                          );
                        },
                        child: card(
                          "Users",
                          data!['total_users'].toString(),
                          Icons.people,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const ManageBookingsScreen(),
                            ),
                          );
                        },
                        child: card(
                          "Bookings",
                          data!['total_bookings'].toString(),
                          Icons.book,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const ManagePaymentsScreen(),
                            ),
                          );
                        },
                        child: card(
                          "Payments",
                          data!['total_payments'].toString(),
                          Icons.payments,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const VehicleLogsScreen(),
                            ),
                          );
                        },
                        child: card(
                          "Vehicle Logs",
                          data!['total_vehicle_logs'].toString(),
                          Icons.directions_car,
                        ),
                      ),

                      card(
                        "Slots",
                        data!['total_slots'].toString(),
                        Icons.local_parking,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}