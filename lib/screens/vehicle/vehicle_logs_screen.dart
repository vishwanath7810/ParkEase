import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

class VehicleLogsScreen
    extends StatefulWidget {

  const VehicleLogsScreen({
    super.key,
  });

  @override
  State<VehicleLogsScreen>
  createState() =>
      _VehicleLogsScreenState();
}

class _VehicleLogsScreenState
    extends State<VehicleLogsScreen> {

  List logs = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadLogs();
  }

  Future<void> loadLogs() async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/vehicle-logs",
      ),
    );

    setState(() {
      logs = jsonDecode(response.body);
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Vehicle Logs",
        ),
      ),

      body: loading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : ListView.builder(
        itemCount: logs.length,

        itemBuilder:
            (context, index) {

          final log =
          logs[index];

          return Card(
            margin:
            const EdgeInsets.all(
                10),

            child: ListTile(

              leading: Icon(
                log["status"] ==
                    "IN"
                    ? Icons.login
                    : Icons.logout,
              ),

              title: Text(
                log["vehicle_number"],
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  Text(
                    "Slot : ${log["slot_id"]}",
                  ),

                  Text(
                    "Entry : ${log["entry_time"]}",
                  ),

                  Text(
                    "Exit : ${log["exit_time"]}",
                  ),
                ],
              ),

              trailing: Text(
                log["status"],
              ),
            ),
          );
        },
      ),
    );
  }
}