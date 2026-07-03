import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import '../../models/booking_model.dart';
import '../../services/booking_service.dart';
import '../../services/session_service.dart';
import '../auth/login_screen.dart';
import '../parking/history_screen.dart';
import '../parking/slots_screen.dart';
import '../profile/profile_screen.dart';

import 'booking_details_screen.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() =>
      _UserDashboardScreenState();
}

class _UserDashboardScreenState
    extends State<UserDashboardScreen> {

  Map<String, dynamic>? dashboardData;
  List activeBookings = [];
  bool isLoading = true;
  String userName = "";

  @override
  void initState() {
    super.initState();

    loadDashboard();
    loadUser();
    loadActiveBooking();
  }


  Future<void> loadActiveBooking() async {

    final prefs =
    await SharedPreferences.getInstance();

    int userId =
        prefs.getInt("userId") ?? 0;

    print("USER ID => $userId");

    final data =
    await BookingService()
        .getActiveBookings(userId);

    print("ACTIVE BOOKING => $data");

    setState(() {
      activeBookings = data;
    });
  }



  Future<void> refreshDashboard() async {
    await loadDashboard();
    await loadUser();
    await loadActiveBooking();
  }




  Future<void> loadUser() async {

    final prefs =
    await SharedPreferences.getInstance();

    setState(() {
      userName =
          prefs.getString("name") ?? "";
    });
  }

  Future<void> loadDashboard() async {
    final response = await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/dashboard",
      ),
    );

    setState(() {
      dashboardData = jsonDecode(
        response.body,
      );

      isLoading = false;
    });
  }

  Widget buildCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white.withValues(
          alpha: 0.12,
        ),

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            size: 34,
            color: Colors.white,
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "User Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight:
            FontWeight.bold,
          ),
        ),

        centerTitle: true,

        backgroundColor:
        AppColors.backgroundStart,

        elevation: 0,

        actions: [
          IconButton(
            onPressed: () async {

              await SessionService.logout();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const LoginScreen(),
                ),
                    (route) => false,
              );
            },
            icon: const Icon(
              Icons.logout,
              color: Colors.white,
            ),
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin:
            Alignment.topLeft,
            end:
            Alignment.bottomRight,
            colors: [
              AppColors.backgroundStart,
              AppColors.backgroundEnd,
            ],
          ),
        ),

        child: SafeArea(
          child: isLoading
              ? const Center(
            child:
            CircularProgressIndicator(
              color: Colors.white,
            ),
          )
              : RefreshIndicator(
            color: AppColors.backgroundStart,
            onRefresh: refreshDashboard,
            child: SingleChildScrollView(
            child: Padding(
              padding:
              const EdgeInsets.all(
                  20),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(
                    "Welcome $userName ",
                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                      fontSize:
                      28,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 30),

                  GridView.count(
                    crossAxisCount: 2,

                    shrinkWrap: true,

                    physics:
                    const NeverScrollableScrollPhysics(),

                    crossAxisSpacing:
                    15,

                    mainAxisSpacing:
                    15,

                    children: [

                      buildCard(
                        title:
                        "Available",
                        value:
                        dashboardData![
                        'available_slots']
                            .toString(),
                        icon:
                        Icons.check_circle,
                      ),

                      buildCard(
                        title:
                        "Occupied",
                        value:
                        dashboardData![
                        'occupied_slots']
                            .toString(),
                        icon:
                        Icons.cancel,
                      ),

                      buildCard(
                        title:
                        "Bookings",
                        value:
                        dashboardData![
                        'total_bookings']
                            .toString(),
                        icon:
                        Icons.book,
                      ),

                      buildCard(
                        title:
                        "Total Slots",
                        value:
                        dashboardData![
                        'total_slots']
                            .toString(),
                        icon:
                        Icons.local_parking,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  if (activeBookings.isNotEmpty)

                    Column(
                      children: activeBookings.map((booking) {

                        return Container(
                          margin: const EdgeInsets.only(
                            bottom: 15,
                          ),

                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white24,
                            ),
                          ),

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                             /* Row(
                                children: [

                                  const CircleAvatar(
                                    radius: 22,
                                    child: Icon(
                                      Icons.directions_car,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          booking["vehicle_number"]
                                              .toString(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight:
                                            FontWeight.bold,
                                          ),
                                        ),

                                        Text(
                                          "Slot ${booking["slot_number"]}",
                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Container(
                                    padding:
                                    const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius:
                                      BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      "ACTIVE",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
*/
                              const SizedBox(height: 15),

                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                   //   icon: const Icon(Icons.visibility),
                                      label: const Text("View Parking Slots Details"),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => BookingDetailsScreen(
                                              booking: booking,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );

                      }).toList(),
                    ),

                  const SizedBox(
                      height: 30),

                  const Text(
                    "Quick Actions",
                    style:
                    TextStyle(
                      color:
                      Colors.white,
                      fontSize:
                      20,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  const SizedBox(
                      height: 20),

              Column(
                children: [


              SizedBox(
              width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.local_parking),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SlotsScreen(),
                      ),
                    );
                  },
                  label: const Text(
                    "Parking Slots",
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.history),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HistoryScreen(),
                      ),
                    );
                  },
                  label: const Text(
                    "Booking History",
                  ),
                ),
              ),

              const SizedBox(height: 15),



              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.person),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ProfileScreen(),
                      ),
                    );
                  },
                  label: const Text(
                    "Profile",
                  ),
                ),
              ),

              ],
            )

            ],
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}