import 'package:shared_preferences/shared_preferences.dart';

class SessionService {

  static Future<void> saveUser({
    required int userId,
    required String name,
    required String email,
    required String role,
  }) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setBool(
      "isLoggedIn",
      true,
    );

    await prefs.setInt(
      "userId",
      userId,
    );

    await prefs.setString(
      "name",
      name,
    );

    await prefs.setString(
      "email",
      email,
    );

    await prefs.setString(
      "role",
      role,
    );
  }

  static Future<bool> isLoggedIn() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getBool(
      "isLoggedIn",
    ) ??
        false;
  }

  static Future<String> getRole() async {

    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString(
      "role",
    ) ??
        "user";
  }

  static Future<void> logout() async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.clear();
  }
}