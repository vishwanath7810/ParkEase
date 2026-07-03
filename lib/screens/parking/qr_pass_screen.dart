import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/constants/app_colors.dart';
import 'history_screen.dart';

class QRPassScreen extends StatelessWidget {

  final int bookingId;
  final String slotNumber;
  final String vehicleNumber;

  const QRPassScreen({
    super.key,
    required this.bookingId,
    required this.slotNumber,
    required this.vehicleNumber,
  });

  @override
  Widget build(BuildContext context) {

    final qrData = jsonEncode({
      "booking_id": bookingId,
      "slot_number": slotNumber,
      "vehicle_number": vehicleNumber,
      "parking_system": "ParkEase"
    });

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "QR Parking Pass",
        ),
        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,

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
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                const SizedBox(height: 20),

                const Icon(
                  Icons.verified,
                  color: Colors.greenAccent,
                  size: 80,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Booking Confirmed",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(25),
                  ),

                  child: Column(
                    children: [

                      const Text(
                        "Smart Parking Pass",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      QrImageView(
                        data: qrData,
                        size: 220,
                        version:
                        QrVersions.auto,
                      ),

                      const SizedBox(height: 20),

                      Divider(),

                      const SizedBox(height: 15),

                      _infoTile(
                        "Booking ID",
                        bookingId.toString(),
                      ),

                      _infoTile(
                        "Slot Number",
                        slotNumber,
                      ),

                      _infoTile(
                        "Vehicle Number",
                        vehicleNumber,
                      ),

                      _infoTile(
                        "Status",
                        "CONFIRMED",
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton.icon(

                    onPressed: () {

                      Navigator.pushReplacement(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const HistoryScreen(),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.history,
                    ),

                    label: const Text(
                      "View History",
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: OutlinedButton.icon(

                    onPressed: () {

                      Navigator.popUntil(
                        context,
                            (route) =>
                        route.isFirst,
                      );
                    },

                    icon: const Icon(
                      Icons.home,
                    ),

                    label: const Text(
                      "Go To Dashboard",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(
      String title,
      String value,
      ) {

    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontWeight:
              FontWeight.w600,
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}