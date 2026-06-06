import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../Models/ContactModel.dart';
import 'package:firebase_auth/firebase_auth.dart';
class ContactController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  RxBool isLoading = false.obs;
  RxList<ContactModel> contactList = <ContactModel>[].obs;
  final user = FirebaseAuth.instance.currentUser;
  // ================= SEND MESSAGE =================
  Future<void> sendMessage({
    required String name,
    required String email,
    required String message,
  }) async {
    try {
      isLoading.value = true;

      await firestore.collection("contact_messages").add({
        "name": name,
        "email": email,
        "message": message,
        "userId": user?.uid,
        "isRead": false,
        "createdAt": DateTime.now(),
      });

      Get.snackbar(
        "Success ❤️",
        "Message sent successfully",
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ================= GET ALL MESSAGES (ADMIN) =================
  void fetchMessages() {
    firestore
        .collection("contact_messages")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .listen((snapshot) {
      contactList.value = snapshot.docs
          .map((doc) => ContactModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // ================= MARK AS READ =================
  Future<void> markAsRead(String id) async {
    await firestore.collection("contact_messages").doc(id).update({
      "isRead": true,
    });
  }

  // ================= DELETE MESSAGE =================
  Future<void> deleteMessage(String id) async {
    await firestore.collection("contact_messages").doc(id).delete();

    Get.snackbar(
      "Deleted",
      "Message removed successfully",
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
    );
  }
}