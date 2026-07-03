import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

class ManagePaymentsScreen
    extends StatefulWidget {

  const ManagePaymentsScreen({
    super.key,
  });

  @override
  State<ManagePaymentsScreen>
  createState() =>
      _ManagePaymentsScreenState();
}

class _ManagePaymentsScreenState
    extends State<ManagePaymentsScreen> {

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
        "${ApiConstants.baseUrl}/admin/payments",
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
        title:
        const Text(
          "Payments",
        ),
      ),

      body: ListView.builder(

        itemCount:
        payments.length,

        itemBuilder:
            (context,index){

          final payment =
          payments[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(

              leading: const CircleAvatar(
                child: Icon(Icons.payments),
              ),

              title: Text(
                "₹ ${payment["amount"]}",
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    "Booking ID : ${payment["booking_id"]}",
                  ),

                  Text(
                    "Method : ${payment["payment_method"]}",
                  ),

                  Text(
                    "Status : ${payment["payment_status"]}",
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