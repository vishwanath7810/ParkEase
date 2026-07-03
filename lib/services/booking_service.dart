import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';

Future<List<dynamic>> getActiveBookings(
    int userId) async {

  final response = await http.get(
    Uri.parse(
      "${ApiConstants.baseUrl}/active-bookings/$userId",
    ),
  );

  return jsonDecode(response.body);
}