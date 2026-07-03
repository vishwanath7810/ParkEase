import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/login_screen.dart';

class ProfileScreen
    extends StatefulWidget {

  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen>
  createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  String name = "";
  String email = "";
  String role = "";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    setState(() {

      name =
          prefs.getString("name") ??
              "";

      email =
          prefs.getString("email") ??
              "";

      role =
          prefs.getString("role") ??
              "";
    });
  }

  Future<void> logout() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (_) =>
        const LoginScreen(),
      ),

          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Profile"),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 50,
              child:
              Icon(Icons.person,
                  size: 50),
            ),

            const SizedBox(
                height: 20),

            ListTile(
              title:
              const Text("Name"),
              subtitle:
              Text(name),
            ),

            ListTile(
              title:
              const Text("Email"),
              subtitle:
              Text(email),
            ),

            ListTile(
              title:
              const Text("Role"),
              subtitle:
              Text(role),
            ),

            const SizedBox(
                height: 30),

            SizedBox(
              width:
              double.infinity,

              child:
              ElevatedButton(
                onPressed:
                logout,

                child:
                const Text(
                  "Logout",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}