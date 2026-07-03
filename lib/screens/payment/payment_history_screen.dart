import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

class PaymentHistoryScreen
    extends StatefulWidget {

  const PaymentHistoryScreen({
    super.key,
  });

  @override
  State<PaymentHistoryScreen>
  createState() =>
      _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState
    extends State<PaymentHistoryScreen> {

  List payments = [];

  @override
  void initState() {
    super.initState();
    loadPayments();
  }

  Future<void> loadPayments() async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/payments",
      ),
    );

    setState(() {
      payments =
          jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Payment History",
        ),
      ),

      body: ListView.builder(

        itemCount: payments.length,

        itemBuilder: (context,index){

          final payment =
          payments[index];

          return Card(

            child: ListTile(

              leading:
              const Icon(Icons.payments),

              title: Text(
                "₹${payment["amount"]}",
              ),

              subtitle: Text(
                payment["payment_time"]
                    .toString(),
              ),
            ),
          );
        },
      ),
    );
  }
}