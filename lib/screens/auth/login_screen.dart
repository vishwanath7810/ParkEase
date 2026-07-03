import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease/screens/auth/register_screen.dart';

import '../../core/constants/app_colors.dart';
import '../../services/auth_service.dart';
import '../../services/dashboard_service.dart';
import '../../services/session_service.dart';
import '../../widgets/glass_card.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final authService = AuthService();

  bool obscureText = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.backgroundStart,
              AppColors.backgroundEnd,
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Center(
              child: SingleChildScrollView(
                child: GlassCard(
                  child: Padding(
                    padding:
                    const EdgeInsets.all(24),

                    child: Column(
                      mainAxisSize:
                      MainAxisSize.min,

                      children: [

                        const Icon(
                          Icons.local_parking,
                          size: 80,
                          color: Colors.white,
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "ParkEase",
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight:
                            FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Find. Book. Park.",
                          style: GoogleFonts.poppins(
                            color:
                            Colors.white70,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 40),

                        TextField(
                          controller:
                          emailController,

                          style:
                          const TextStyle(
                            color:
                            Colors.white,
                          ),

                          decoration:
                          InputDecoration(
                            hintText:
                            "Email Address",

                            hintStyle:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),

                            filled: true,

                            fillColor:
                            Colors.white
                                .withValues(
                              alpha: 0.15,
                            ),

                            prefixIcon:
                            const Icon(
                              Icons.email,
                              color:
                              Colors.white,
                            ),

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  18),
                              borderSide:
                              BorderSide
                                  .none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller:
                          passwordController,

                          obscureText:
                          obscureText,

                          style:
                          const TextStyle(
                            color:
                            Colors.white,
                          ),

                          decoration:
                          InputDecoration(
                            hintText:
                            "Password",

                            hintStyle:
                            const TextStyle(
                              color:
                              Colors.white70,
                            ),

                            filled: true,

                            fillColor:
                            Colors.white
                                .withValues(
                              alpha: 0.15,
                            ),

                            prefixIcon:
                            const Icon(
                              Icons.lock,
                              color:
                              Colors.white,
                            ),

                            suffixIcon:
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  obscureText =
                                  !obscureText;
                                });
                              },
                              icon: Icon(
                                obscureText
                                    ? Icons
                                    .visibility
                                    : Icons
                                    .visibility_off,
                                color:
                                Colors.white,
                              ),
                            ),

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  18),
                              borderSide:
                              BorderSide
                                  .none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        SizedBox(
                          width:
                          double.infinity,
                          height: 55,

                          child:
                          ElevatedButton(
                            onPressed: () async {

                              final result =
                              await authService.login(
                                email: emailController.text,
                                password: passwordController.text,
                              );
                              print(result);

                              print("LOGIN RESPONSE => $result");
                              print("=================================");

                              await SessionService.saveUser(
                                userId: result["user_id"],
                                name: result["name"],
                                email: result["email"],
                                role: result["role"],
                              );

                              if (result["success"] == true) {
                                final role = result["role"];

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Login Success",
                                    ),
                                  ),
                                );

                                print(result);

                                print("ROLE => ${result["role"]}");
                                print("USER ID => ${result["user_id"]}");
                                print("GOING TO DASHBOARD");
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DashboardScreen(
                                          role: result["role"],
                                        ),
                                  ),
                                );
                                print("Login Response:");
                                print(result);

                              } else {

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Login Failed",
                                    ),
                                  ),
                                );
                              }
                            },

                            style:
                            ElevatedButton
                                .styleFrom(
                              backgroundColor:
                              Colors.white,

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    18),
                              ),
                            ),




                            child: Text(
                              "Login",
                              style:
                              GoogleFonts
                                  .poppins(
                                color:
                                AppColors
                                    .primary,
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),

                          ),
                        ),

                        const SizedBox(height: 20),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const RegisterScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Create Account",
                            style:
                            GoogleFonts
                                .poppins(
                              color:
                              Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}