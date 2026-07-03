import 'package:flutter/material.dart';

class BookingDetailsScreen
    extends StatelessWidget {

  final Map booking;

  const BookingDetailsScreen({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Booking Details",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Card(
          child: Padding(
            padding:
            const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  "Booking ID : ${booking["id"]}",
                ),

                const SizedBox(height: 15),

                Text(
                  "Slot : ${booking["slot_number"]}",
                ),

                const SizedBox(height: 15),

                Text(
                  "Vehicle : ${booking["vehicle_number"]}",
                ),

                const SizedBox(height: 15),

                Text(
                  "Booking Time : ${booking["booking_time"]}",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}