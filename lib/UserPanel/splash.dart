import 'dart:async';
import 'package:flutter/material.dart';
import 'package:miniproject/UserPanel/WelcomeScreen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) {
          return WelcomeScreen();
        }),
      );
    });

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255), 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 180,
              height: 180,
            ),

            //  SizedBox(height: 20),
            //  Text(
            //   "TinyNest",
            //   style: TextStyle(
            //     fontSize: 28,
            //     fontWeight: FontWeight.bold,
            //     color: Color.fromARGB(255, 243, 92, 130),
            //   ),
            // ),

            //  SizedBox(height: 10),

            // const Text(
            //   "Baby Shop Hub",
            //   style: TextStyle(
            //     fontSize: 16,
            //     color: Color.fromARGB(255, 80, 71, 71),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
