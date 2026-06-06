import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  RxInt cartCount = 0.obs;
  RxList<String> cartIds = <String>[].obs;
  User? get user => auth.currentUser;
  bool isInCart(String productId) {
    return cartIds.contains(productId);
  }
  @override
  void onInit() {
    super.onInit();
    listenCartCount();
  }
  // ================= ADD TO CART =================
  Future<void> addToCart({
    required String productId,
    required String name,
    required String image,
    required double price,
    required int quantity,
    required double deliveryCharges,
  }) async {
    try {
      String uid = auth.currentUser!.uid;

      double total = price * quantity;

      DocumentReference docRef = firestore
          .collection("carts")
          .doc(uid)
          .collection("items")
          .doc(productId);

      DocumentSnapshot snapshot = await docRef.get();

      if (snapshot.exists) {
        int oldQty = snapshot["quantity"];

        int newQty = oldQty + quantity;

        await docRef.update({
          "quantity": newQty,
          "total": price * newQty,

          // IMPORTANT
          "deliveryCharges": deliveryCharges,
        });
      } else {
        await docRef.set({
          "productId": productId,
          "name": name,
          "image": image,
          "price": price,
          "quantity": quantity,
          "total": total,

          // IMPORTANT
          "deliveryCharges": deliveryCharges,

          "createdAt": DateTime.now(),
        });
      }

      Get.snackbar(
        "Success",
        "Product added to cart",
        backgroundColor: Colors.white,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.white);
    }
  }
  // ================= GET CART =================

  Stream<QuerySnapshot> getCart() {
    if (user == null) {
      return const Stream.empty();
    }

    return firestore
        .collection("carts")
        .doc(user!.uid)
        .collection("items")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  // ================= UPDATE QTY =================

  Future<void> updateQty(String productId, int qty, double price) async {
    if (user == null) return;

    if (qty <= 0) {
      await removeItem(productId);
      return;
    }

    await firestore
        .collection("carts")
        .doc(user!.uid)
        .collection("items")
        .doc(productId)
        .update({"quantity": qty, "total": qty * price});
  }

  // ================= REMOVE ITEM =================

  Future<void> removeItem(String productId) async {
    if (user == null) return;

    await firestore
        .collection("carts")
        .doc(user!.uid)
        .collection("items")
        .doc(productId)
        .delete();

    cartIds.remove(productId);

    cartCount.value = cartIds.length;

    Get.snackbar("Removed", "Item removed from cart");
  }

  // ================= CLEAR CART =================

  Future<void> clearCart() async {
    if (user == null) return;

    var snapshot = await firestore
        .collection("carts")
        .doc(user!.uid)
        .collection("items")
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.delete();
    }

    cartIds.clear();
    cartCount.value = 0;

    Get.snackbar("Cart Cleared", "All items removed");
  }

  // ================= CART COUNT =================
  void listenCartCount() {
    auth.authStateChanges().listen((user) {
      if (user == null) {
        cartCount.value = 0;
        cartIds.clear();
        return;
      }

      firestore
          .collection("carts")
          .doc(user.uid)
          .collection("items")
          .snapshots()
          .listen((snapshot) {
            cartCount.value = snapshot.docs.length;

            cartIds.value = snapshot.docs.map((doc) => doc.id).toList();
          });
    });
  }
}
