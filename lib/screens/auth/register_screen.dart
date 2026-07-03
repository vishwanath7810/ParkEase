import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';
import '../../services/auth_service.dart';
import '../../widgets/glass_card.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final authService = AuthService();

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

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
                          Icons.person_add_alt_1,
                          size: 70,
                          color: Colors.white,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          "Create Account",
                          style:
                          GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Join ParkEase Today",
                          style:
                          GoogleFonts.poppins(
                            color:
                            Colors.white70,
                          ),
                        ),

                        const SizedBox(height: 30),

                        _buildTextField(
                          controller:
                          nameController,
                          hint: "Full Name",
                          icon: Icons.person,
                        ),

                        const SizedBox(height: 16),

                        _buildTextField(
                          controller:
                          emailController,
                          hint: "Email Address",
                          icon: Icons.email,
                        ),

                        const SizedBox(height: 16),

                        _buildPasswordField(
                          controller:
                          passwordController,
                          hint: "Password",
                          obscure:
                          obscurePassword,
                          onTap: () {
                            setState(() {
                              obscurePassword =
                              !obscurePassword;
                            });
                          },
                        ),

                        const SizedBox(height: 16),

                        _buildPasswordField(
                          controller:
                          confirmPasswordController,
                          hint:
                          "Confirm Password",
                          obscure:
                          obscureConfirmPassword,
                          onTap: () {
                            setState(() {
                              obscureConfirmPassword =
                              !obscureConfirmPassword;
                            });
                          },
                        ),

                        const SizedBox(height: 30),

                        SizedBox(
                          width:
                          double.infinity,
                          height: 55,

                          child:
                          ElevatedButton(
                            onPressed: () async {

                              if (passwordController.text !=
                                  confirmPasswordController.text) {

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Passwords do not match"),
                                  ),
                                );
                                return;
                              }

                              final result = await authService.register(
                                name: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                              );

                              print(result);


                              if (result["message"] != null) {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                          size: 80,
                                        ),
                                        const SizedBox(height: 15),
                                        const Text(
                                          "Registration Successful",
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          result["message"].toString(),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 20),
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(context);

                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => const LoginScreen(),
                                              ),
                                            );
                                          },
                                          child: const Text("Continue to Login"),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result["message"]),
                                ),
                              );

                              // Go to Login after successful registration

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
                              "Create Account",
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

                        const SizedBox(height: 16),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(
                                context);
                          },
                          child: Text(
                            "Already have an account? Login",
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

  Widget _buildTextField({
    required TextEditingController
    controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white70,
        ),

        filled: true,

        fillColor:
        Colors.white.withValues(
          alpha: 0.15,
        ),

        prefixIcon: Icon(
          icon,
          color: Colors.white,
        ),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController
    controller,
    required String hint,
    required bool obscure,
    required VoidCallback onTap,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white70,
        ),

        filled: true,

        fillColor:
        Colors.white.withValues(
          alpha: 0.15,
        ),

        prefixIcon: const Icon(
          Icons.lock,
          color: Colors.white,
        ),

        suffixIcon: IconButton(
          onPressed: onTap,
          icon: Icon(
            obscure
                ? Icons.visibility
                : Icons.visibility_off,
            color: Colors.white,
          ),
        ),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}