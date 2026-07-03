import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';

class ManageUsersScreen
    extends StatefulWidget {

  const ManageUsersScreen({
    super.key,
  });

  @override
  State<ManageUsersScreen>
  createState() =>
      _ManageUsersScreenState();
}

class _ManageUsersScreenState
    extends State<ManageUsersScreen> {

  List users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {

    final response =
    await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/admin/users",
      ),
    );

    setState(() {
      users =
          jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Users"),
      ),

      body: ListView.builder(

        itemCount: users.length,

        itemBuilder:
            (context,index){

          final user =
          users[index];

          return Card(
            child: ListTile(

              leading:
              const CircleAvatar(
                child:
                Icon(Icons.person),
              ),

              title:
              Text(user["name"]),

              subtitle:
              Text(user["email"]),

              trailing:
              Text(user["role"]),
            ),
          );
        },
      ),
    );
  }
}