import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

class ManageBookingsScreen
    extends StatefulWidget {

  const ManageBookingsScreen({
    super.key,
  });

  @override
  State<ManageBookingsScreen>
  createState() =>
      _ManageBookingsScreenState();
}

class _ManageBookingsScreenState
    extends State<ManageBookingsScreen> {

  List bookings = [];

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  Future<void> loadBookings() async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/admin/bookings",
      ),
    );

    setState(() {
      bookings =
          jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text(
          "Bookings",
        ),
      ),

      body: ListView.builder(

        itemCount:
        bookings.length,

        itemBuilder:
            (context,index){

          final booking =
          bookings[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.local_parking),
              ),

              title: Text(
                booking["vehicle_number"]
                    .toString(),
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Text(
                    "Booking ID : ${booking["booking_id"]}",
                  ),

                  Text(
                    "Slot ID : ${booking["slot_id"]}",
                  ),

                  Text(
                    "User ID : ${booking["user_id"]}",
                  ),

                  Text(
                    booking["booking_time"]
                        .toString(),
                  ),
                ],
              ),
            )
          );
        },
      ),
    );
  }
}