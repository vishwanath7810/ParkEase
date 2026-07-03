import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/booking_model.dart';
import '../../services/booking_service.dart';

class BookingDetailsScreen extends StatelessWidget {
  final Map booking;

  const BookingDetailsScreen({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundStart,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Booking Details",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.backgroundStart,
              AppColors.backgroundEnd,
            ],
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius:
                  BorderRadius.circular(25),

                  border: Border.all(
                    color: Colors.white24,
                  ),
                ),

                child: Column(
                  children: [

                    const CircleAvatar(
                      radius: 42,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.local_parking,
                        size: 45,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      booking["vehicle_number"]
                          .toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),

                      child: const Text(
                        "ACTIVE BOOKING",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              buildInfoCard(
                icon: Icons.confirmation_number,
                title: "Booking ID",
                value:
                booking["id"].toString(),
              ),

              buildInfoCard(
                icon: Icons.local_parking,
                title: "Slot Number",
                value: booking["slot_number"]
                    .toString(),
              ),

              buildInfoCard(
                icon: Icons.directions_car,
                title: "Vehicle Number",
                value: booking[
                "vehicle_number"]
                    .toString(),
              ),

              buildInfoCard(
                icon: Icons.info_outline,
                title: "Status",
                value: "ACTIVE",
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  icon: const Icon(
                    Icons.cancel,
                    color: Colors.white,
                  ),

                  label: const Text(
                    "Cancel Booking",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.red,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),
                  ),

                  onPressed: () async {

                    bool? confirm =
                    await showDialog(
                      context: context,
                      builder: (_) =>
                          AlertDialog(
                            title: const Text(
                              "Cancel Booking",
                            ),

                            content:
                            const Text(
                              "Are you sure you want to cancel this booking?",
                            ),

                            actions: [

                              TextButton(
                                onPressed: () {
                                  Navigator.pop(
                                    context,
                                    false,
                                  );
                                },
                                child:
                                const Text(
                                  "No",
                                ),
                              ),

                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(
                                    context,
                                    true,
                                  );
                                },
                                child:
                                const Text(
                                  "Yes",
                                ),
                              ),
                            ],
                          ),
                    );

                    if (confirm == true) {

                      await BookingService()
                          .cancelBooking(
                        booking["id"],
                      );

                      if (context.mounted) {

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Booking Cancelled Successfully",
                            ),
                          ),
                        );

                        Navigator.pop(
                          context,
                          true,
                        );
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(
          0.12,
        ),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white24,
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}