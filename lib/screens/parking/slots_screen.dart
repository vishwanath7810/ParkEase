import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import 'booking_screen.dart';

class SlotsScreen extends StatefulWidget {
  const SlotsScreen({super.key});

  @override
  State<SlotsScreen> createState() =>
      _SlotsScreenState();
}

class _SlotsScreenState
    extends State<SlotsScreen> {

  List slots = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadSlots();
  }

  Future<void> loadSlots()
  async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/slots",
      ),
    );

    setState(() {
      slots =
          jsonDecode(response.body);

      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
        const Text(
          "Parking Slots",
        ),
      ),

      body: loading
          ? const Center(
        child:
        CircularProgressIndicator(),
      )
          : GridView.builder(
        padding:
        const EdgeInsets.all(
            16),

        itemCount:
        slots.length,

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount:
          2,
          crossAxisSpacing:
          15,
          mainAxisSpacing:
          15,
        ),

        itemBuilder:
            (context, index) {

          final slot =
          slots[index];

          bool available =
              slot['status'] ==
                  "Available";

          return GestureDetector(
            onTap: () {

              if (available) {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        BookingScreen(
                          slotId:
                          slot['id'],
                          slotNumber:
                          slot[
                          'slot_number'],
                        ),
                  ),
                );
              }
            },

            child: Container(
              decoration:
              BoxDecoration(
                color: available
                    ? Colors.green
                    : Colors.red,

                borderRadius:
                BorderRadius
                    .circular(
                    20),
              ),

              child: Column(
                mainAxisAlignment:
                MainAxisAlignment
                    .center,

                children: [

                  const Icon(
                    Icons
                        .local_parking,
                    color:
                    Colors
                        .white,
                    size: 40,
                  ),

                  const SizedBox(
                      height:
                      10),

                  Text(
                    slot[
                    'slot_number'],

                    style:
                    const TextStyle(
                      color:
                      Colors
                          .white,
                      fontSize:
                      22,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  Text(
                    slot[
                    'status'],

                    style:
                    const TextStyle(
                      color:
                      Colors
                          .white,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}