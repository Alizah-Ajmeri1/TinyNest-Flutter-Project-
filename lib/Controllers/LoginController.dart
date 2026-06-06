import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isVisible = false.obs;

  Future<UserCredential?> LoginMethod(
    String userEmail,
    String userPassword,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: userEmail,
        password: userPassword,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Error",
        e.message ?? "Something wrong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0XFFFF4A4C),
        colorText: Colors.white,
      );
    }
  }

  Future<String> resetPassword(String email) async {
  try {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    return "success";
  } on FirebaseAuthException catch (e) {

    if (e.code == 'user-not-found') {
      return "not_found";
    } 
    else if (e.code == 'invalid-email') {
      return "invalid_email";
    } 
    else {
      return "error";
    }

  } catch (e) {
    return "error";
  }
}
}
