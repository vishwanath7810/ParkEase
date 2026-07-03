import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import '../payment/payment_screen.dart';

class BookingScreen extends StatefulWidget {

  final int slotId;
  final String slotNumber;

  const BookingScreen({
    super.key,
    required this.slotId,
    required this.slotNumber,
  });

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {

  final vehicleController =
  TextEditingController();

  bool loading = false;

  Future<void> bookSlot() async {

    if (vehicleController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Enter Vehicle Number",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {

      final prefs =
      await SharedPreferences.getInstance();

      int userId =
          prefs.getInt("userId") ?? 0;

      final response =
      await http.post(
        Uri.parse(
          "${ApiConstants.baseUrl}/book-slot",
        ),

        headers: {
          "Content-Type":
          "application/json",
        },

        body: jsonEncode({
          "user_id": userId,
          "slot_id": widget.slotId,
          "vehicle_number":
          vehicleController.text,
        }),
      );

      final data =
      jsonDecode(response.body);

      setState(() {
        loading = false;
      });

      if (data["success"] == true) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              data["message"],
            ),
          ),
        );

        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (_) =>
                PaymentScreen(
                  slotNumber:
                  widget.slotNumber,
                  vehicleNumber:
                  vehicleController
                      .text,
                ),
          ),
        );

      } else {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              data["message"] ??
                  "Booking Failed",
            ),
          ),
        );
      }

    } catch (e) {

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
          Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text(
          "Book Parking Slot",
        ),
      ),

      body: Container(
        width: double.infinity,

        decoration:
        const BoxDecoration(
          gradient:
          LinearGradient(
            begin:
            Alignment.topLeft,
            end:
            Alignment.bottomRight,
            colors: [
              AppColors
                  .backgroundStart,
              AppColors
                  .backgroundEnd,
            ],
          ),
        ),

        child: Padding(
          padding:
          const EdgeInsets.all(
              20),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,

            children: [

              const SizedBox(
                  height: 20),

              Card(
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius
                      .circular(
                      20),
                ),

                child: Padding(
                  padding:
                  const EdgeInsets
                      .all(20),

                  child: Column(
                    children: [

                      const Icon(
                        Icons
                            .local_parking,
                        size: 60,
                        color: Colors
                            .blue,
                      ),

                      const SizedBox(
                          height:
                          10),

                      Text(
                        widget
                            .slotNumber,

                        style:
                        const TextStyle(
                          fontSize:
                          30,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),

                      const SizedBox(
                          height:
                          10),

                      const Text(
                        "Selected Parking Slot",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                  height: 25),

              TextField(
                controller:
                vehicleController,

                decoration:
                InputDecoration(
                  filled: true,

                  fillColor:
                  Colors.white,

                  hintText:
                  "Vehicle Number",

                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius
                        .circular(
                        15),
                  ),
                ),
              ),

              const SizedBox(
                  height: 30),

              SizedBox(
                width:
                double.infinity,
                height: 55,

                child:
                ElevatedButton(

                  onPressed:
                  loading
                      ? null
                      : bookSlot,

                  child: loading
                      ? const CircularProgressIndicator()
                      : const Text(
                    "Book Slot",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}