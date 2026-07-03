import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';
import '../parking/qr_pass_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String slotNumber;
  final String vehicleNumber;

  const PaymentScreen({
    super.key,
    required this.slotNumber,
    required this.vehicleNumber,
  });

  @override
  State<PaymentScreen> createState() =>
      _PaymentScreenState();
}

class _PaymentScreenState
    extends State<PaymentScreen> {

  bool loading = false;

  Future<void> makePayment() async {

    setState(() {
      loading = true;
    });

    try {

      final response =
      await http.post(
        Uri.parse(
          "${ApiConstants.baseUrl}/make-payment",
        ),

        headers: {
          "Content-Type":
          "application/json",
        },

        body: jsonEncode({
          "booking_id": 1,
          "amount": 50,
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
          const SnackBar(
            content: Text(
              "Payment Successful",
            ),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                QRPassScreen(
                  bookingId: 1,
                  slotNumber:
                  widget.slotNumber,
                  vehicleNumber:
                  widget.vehicleNumber,
                ),
          ),
        );

      } else {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              data["message"] ??
                  "Payment Failed",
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

  Widget paymentTile({
    required IconData icon,
    required String title,
  }) {

    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 30,
          ),

          const SizedBox(width: 15),

          Text(
            title,
            style:
            const TextStyle(
              fontSize: 16,
              fontWeight:
              FontWeight.w600,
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
        title:
        const Text(
          "Payment",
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
            children: [

              const SizedBox(
                  height: 20),

              Container(
                width:
                double.infinity,

                padding:
                const EdgeInsets
                    .all(20),

                decoration:
                BoxDecoration(
                  color:
                  Colors.white,
                  borderRadius:
                  BorderRadius
                      .circular(
                      20),
                ),

                child: Column(
                  children: [

                    const Text(
                      "Parking Fee",
                      style:
                      TextStyle(
                        fontSize:
                        18,
                      ),
                    ),

                    const SizedBox(
                        height:
                        10),

                    const Text(
                      "₹50",
                      style:
                      TextStyle(
                        fontSize:
                        40,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),

                    const SizedBox(
                        height:
                        10),

                    Text(
                      "Slot ${widget.slotNumber}",
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 25),

              paymentTile(
                icon:
                Icons.payment,
                title:
                "UPI Payment",
              ),

              paymentTile(
                icon:
                Icons.credit_card,
                title:
                "Credit Card",
              ),

              paymentTile(
                icon:
                Icons.account_balance,
                title:
                "Net Banking",
              ),

              const Spacer(),

              SizedBox(
                width:
                double.infinity,

                height: 55,

                child:
                ElevatedButton(
                  onPressed:
                  loading
                      ? null
                      : makePayment,

                  child: loading
                      ? const CircularProgressIndicator()
                      : const Text(
                    "Pay ₹50",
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