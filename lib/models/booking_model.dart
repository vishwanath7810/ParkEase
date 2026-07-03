import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';

class BookingService {

  Future<List<dynamic>> getSlots() async {

    final response = await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/slots",
      ),
    );

    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getActiveBookings(
      int userId) async {

    final response = await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/active-bookings/$userId",
      ),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String,dynamic>> cancelBooking(
      int bookingId) async {

    final response = await http.post(
      Uri.parse(
        "${ApiConstants.baseUrl}/cancel-booking",
      ),

      headers: {
        "Content-Type":"application/json",
      },

      body: jsonEncode({
        "booking_id": bookingId,
      }),
    );

    return jsonDecode(response.body);
  }
}