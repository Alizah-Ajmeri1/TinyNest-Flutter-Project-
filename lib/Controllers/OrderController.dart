import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../Models/OrderModel.dart';
class OrderController extends GetxController {
  // ================= FIREBASE =================
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  User? get user => auth.currentUser;
  // ================= CONTROLLER =================
  final TextEditingController fullName = TextEditingController();
  // ================= TRACKING ID =================
  String generateTrackingId() {
    return "TRK-${DateTime.now().millisecondsSinceEpoch}";
  }
  // ================= USERNAME HELPER (IMPORTANT FIX) =================
  String getFinalUserName(String inputName) {
    return inputName.isNotEmpty
        ? inputName
        : (user?.displayName ?? fullName.text);
  }
  // ================= SEND EMAIL =================
  Future<void> sendOrderEmail({
    required String userName,
    required String email,
    required String orderId,
    required double total,
    required String status,
    required String trackingId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'service_id': 'service_k0tyvf7',
          'template_id': 'template_jnd6b51',
          'user_id': 'c3QosYNb4Z55-5-v_',
          'template_params': {
            'user_name': userName,
            'user_email': email,
            'order_id': orderId,
            'total': total.toString(),
            'status': status,
            'tracking_id': trackingId,
          },
        }),
      );

      print("EMAIL STATUS: ${response.statusCode}");
    } catch (e) {
      print("EMAIL ERROR: $e");
    }
  }

  // ================= PLACE ORDER =================
  Future<void> placeOrder({
    required List items,
    required double subtotal,
    required double deliveryCharges,
    required double total,
    required String address,
    required String phone,
    required String userName,
    required String email,
    required String paymentMethod,
  }) async {
    try {
      if (user == null) {
        Get.snackbar("Error", "User not logged in");
        return;
      }

      DocumentReference docRef = firestore.collection("orders").doc();
      String trackingId = generateTrackingId();

      // FINAL USERNAME LOGIC
      String finalUserName = userName.isNotEmpty
          ? userName
          : (user!.displayName ?? fullName.text);

      OrderModel order = OrderModel(
        orderId: docRef.id,
        userId: user!.uid,
        userName: finalUserName,
        items: items,
        subtotal: subtotal,
        deliveryCharges: deliveryCharges,
        total: total,
        address: address,
        phone: phone,
        email: email,
        paymentMethod: paymentMethod,
        status: "Pending",
        trackingId: trackingId,
        adminNote: "",
        orderDate: DateTime.now(),
      );

      await docRef.set(order.toMap());

      // EMAIL FIX
      await sendOrderEmail(
        userName: finalUserName,
        email: email,
        orderId: docRef.id,
        total: total,
        status: "Pending",
        trackingId: trackingId,
      );

      Get.snackbar("Success", "Order placed successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    // ================= CLEAR CART =================

    final cartItems = await firestore
        .collection("carts")
        .doc(user!.uid)
        .collection("items")
        .get();

    for (var item in cartItems.docs) {
      await item.reference.delete();
    }
  }

  // ================= UPDATE STATUS =================
  Future<void> updateOrderStatus({
    required String orderId,
    required String newStatus,
    required String userEmail,
    required String userName,
    required double total,
    required String trackingId,
    String adminNote = "",
  }) async {
    try {
      await firestore.collection("orders").doc(orderId).update({
        "status": newStatus,
        "adminNote": adminNote,
      });

      await sendOrderEmail(
        userName: userName,
        email: userEmail,
        orderId: orderId,
        total: total,
        status: newStatus,
        trackingId: trackingId,
      );

      Get.snackbar(
        "Success",
        "Order status updated",
        backgroundColor: Colors.pinkAccent,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // ================= USER ORDERS =================
  Stream<List<OrderModel>> getUserOrders() {
    final uid = user?.uid;

    if (uid == null) return Stream.value([]);

    return firestore
        .collection("orders")
        .where("userId", isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
          List<OrderModel> orders = snapshot.docs
              .map((doc) => OrderModel.fromMap(doc.data()))
              .toList();

          orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
          return orders;
        });
  }

  // ================= UPDATE ORDER =================
  Future<void> updateOrder({
    required String orderId,
    required String address,
    required String phone,
    required String email,
  }) async {
    try {
      final doc = await firestore.collection("orders").doc(orderId).get();

      if (!doc.exists) {
        Get.snackbar("Error", "Order not found");
        return;
      }

      final data = doc.data() as Map<String, dynamic>;

      if (data["status"] != "Pending") {
        Get.snackbar("Not Allowed", "Only pending orders can be edited");
        return;
      }

      await firestore.collection("orders").doc(orderId).update({
        "address": address.trim(),
        "phone": phone.trim(),
        "email": email.trim(),
        "updatedAt": FieldValue.serverTimestamp(),
      });

      Get.snackbar(
        "Success",
        "Order updated successfully",
        backgroundColor: Colors.pinkAccent,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to update order");
    }
  }

  // ================= CANCEL ORDER =================
  Future<void> cancelOrder(String orderId) async {
    try {
      final doc = await firestore.collection("orders").doc(orderId).get();

      if (!doc.exists) {
        Get.snackbar("Error", "Order not found");
        return;
      }

      final data = doc.data() as Map<String, dynamic>;

      if (data["status"] != "Pending") {
        Get.snackbar("Not Allowed", "Only pending orders can be cancelled");
        return;
      }

      await firestore.collection("orders").doc(orderId).update({
        "status": "Cancelled",
      });

      Get.snackbar(
        "Success",
        "Order cancelled successfully",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // ================= ALL ORDERS =================
  Stream<List<OrderModel>> getAllOrdersStream() {
    return firestore.collection("orders").snapshots().map((snapshot) {
      List<OrderModel> orders = snapshot.docs
          .map((doc) => OrderModel.fromMap(doc.data()))
          .toList();

      orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
      return orders;
    });
  }

  // ================= STATS =================
  Stream<Map<String, int>> getOrderStats() {
    return firestore.collection("orders").snapshots().map((snapshot) {
      int pending = 0;
      int delivered = 0;
      int cancelled = 0;

      for (var doc in snapshot.docs) {
        String status = doc["status"];

        if (status == "Pending") {
          pending++;
        } else if (status == "Delivered") {
          delivered++;
        } else if (status == "Cancelled") {
          cancelled++;
        }
      }

      return {
        "pending": pending,
        "delivered": delivered,
        "cancelled": cancelled,
      };
    });
  }

  Future<void> deleteOrder(String orderId) async {
    try {
      await FirebaseFirestore.instance
          .collection("orders")
          .doc(orderId)
          .delete();

      Get.snackbar(
        "Deleted",
        "Order deleted successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
