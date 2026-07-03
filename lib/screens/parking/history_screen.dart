import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/api_constants.dart';
import '../../core/constants/app_colors.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() =>
      _HistoryScreenState();
}

class _HistoryScreenState
    extends State<HistoryScreen> {

  List history = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {

    try {

      final prefs =
      await SharedPreferences.getInstance();

      final userId =
          prefs.getInt("userId") ?? 0;

      final response =
      await http.get(
        Uri.parse(
          "${ApiConstants.baseUrl}/history/$userId",
        ),
      );

      setState(() {
        history =
            jsonDecode(response.body);

        loading = false;
      });

    } catch (e) {

      setState(() {
        loading = false;
      });
    }
  }

  Widget historyCard(
      Map<String, dynamic> booking) {

    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color:
        Colors.white.withValues(
          alpha: 0.15,
        ),

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color:
          Colors.white24,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              const Icon(
                Icons.local_parking,
                color:
                Colors.white,
              ),

              const SizedBox(
                  width: 10),

              Text(
                booking[
                "slot_number"],

                style:
                const TextStyle(
                  color:
                  Colors.white,
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 15),

          Text(
            "Booking ID : ${booking["booking_id"]}",

            style:
            const TextStyle(
              color:
              Colors.white,
            ),
          ),

          const SizedBox(
              height: 5),

          Text(
            "Vehicle : ${booking["vehicle_number"]}",

            style:
            const TextStyle(
              color:
              Colors.white,
            ),
          ),

          const SizedBox(
              height: 5),

          Text(
            "Time : ${booking["booking_time"]}",

            style:
            const TextStyle(
              color:
              Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text(
          "Booking History",
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,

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

        child: loading

            ? const Center(
          child:
          CircularProgressIndicator(
            color:
            Colors.white,
          ),
        )

            : history.isEmpty

            ? const Center(
          child: Text(
            "No Booking History Found",
            style: TextStyle(
              color:
              Colors.white,
              fontSize: 18,
            ),
          ),
        )

            : RefreshIndicator(
          onRefresh:
          loadHistory,

          child: ListView.builder(
            padding:
            const EdgeInsets.all(
                20),

            itemCount:
            history.length,

            itemBuilder:
                (context, index) {

              return historyCard(
                history[index],
              );
            },
          ),
        ),
      ),
    );
  }
}