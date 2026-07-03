import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';

class VehicleService {

  Future<List<dynamic>> getVehicleLogs()
  async {

    final response = await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/vehicle-logs",
      ),
    );

    return jsonDecode(response.body);
  }
}