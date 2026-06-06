import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Models/UserModel.dart';

class SignUpController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestoe = FirebaseFirestore.instance;
  var isVisible = false.obs;
  Future<UserCredential?> SignUpMethod(
    String userName,
    String userEmail,
    String userPassword,
  ) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: userEmail,
            password: userPassword,
          );
      await userCredential.user!.sendEmailVerification();
      UserModel userModel = UserModel(
        userId: userCredential.user!.uid,
        userName: userName,
        userEmail: userEmail,
        userPassword: userPassword,
        isAdmin: false,
      );
      await _firestoe
          .collection("users")
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());
      return userCredential;
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Error",
        e.message ?? "Something wrong",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0XFFFF4A4C),
        colorText: Colors.white,
      );
    } catch (e) {
      print("ERROR: ${e.toString()}");
    }
  }
}
