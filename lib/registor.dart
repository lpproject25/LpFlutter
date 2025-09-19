import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lp/apiservice/registerapi.dart';
import 'package:lp/login.dart';

class Registor extends StatelessWidget {
  Registor({super.key});

  final formKey = GlobalKey<FormState>();

  final TextEditingController username = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController phone_no = TextEditingController();
  final TextEditingController gender = TextEditingController();
  final TextEditingController email_id = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/download (1).jpg"), // same as login
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Glassmorphic Form
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.height * 0.85,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          const Text(
                            "Register",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Fields
                          buildTextField("User ID", username, Icons.person, "Username required"),
                          buildTextField("Name", name, Icons.account_circle, "Name required"),
                          buildTextField("Age", age, Icons.calendar_today, "Age is required"),
                          buildTextField("Phone No", phone_no, Icons.phone, "Phone number is required"),
                          buildTextField("Gender", gender, Icons.transgender, "Gender is required"),
                          buildTextField("Email ID", email_id, Icons.email, "Email is required"),
                          buildTextField("Password", password, Icons.lock, "Password is required", obscure: true),

                          const SizedBox(height: 16),

                          // Register Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.8),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  Map<String, dynamic> data = {
                                    'Name': name.text,
                                    'Age': age.text,
                                    'Phone_no': phone_no.text,
                                    'Gender': gender.text,
                                    'Email_id': email_id.text,
                                    'Username': email_id.text,
                                    'Password': password.text,
                                  };
                                  regApi(data, context);
                                }
                              },
                              child: const Text(
                                "Register",
                                style: TextStyle(fontSize: 18, color: Colors.black),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Already registered?
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => Login()),
                              );
                            },
                            child: const Text(
                              "Already have an account? Login",
                              style: TextStyle(color: Colors.white),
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
        ],
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller, IconData icon, String validationMsg, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return validationMsg;
          }
          return null;
        },
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
