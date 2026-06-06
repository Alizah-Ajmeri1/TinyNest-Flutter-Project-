import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/LoginController.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();

  LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 16, right: 16, top: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Reset Password",
                style: TextStyle(
                  color: Color.fromARGB(255, 243, 92, 130),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Enter your email to receive a password reset link.",
                style: TextStyle(color: Color(0XFFACA9A7), fontSize: 14),
              ),

              SizedBox(height: 30),

              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  label: Text(
                    "Enter your Email",
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 243, 92, 130),
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  }
                  return null;
                },
              ),

              SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      String res = await controller.resetPassword(
                        email.text.trim(),
                      );

                      if (res == "success") {
                        Get.snackbar("Success", "Reset link sent");
                      } else if (res == "not_found") {
                        Get.snackbar("Error", "No user found");
                      } else if (res == "invalid_email") {
                        Get.snackbar("Error", "Invalid email format");
                      } else {
                        Get.snackbar("Error", "Something went wrong");
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 243, 92, 130),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "Send Reset Link",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 5),
              Center(
                child: TextButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: Text(
                    "Back to Login",
                    style: TextStyle(
                      color: Color.fromARGB(255, 243, 92, 130),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
