import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/UserPanel/CheckoutScreen.dart';
import '../Controllers/CartController.dart';
class CartScreen extends StatelessWidget {
  CartScreen({super.key});
  final CartController controller = Get.put(CartController());
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "My Cart",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            onPressed: () {
              controller.clearCart();
            },
            icon: const Icon(Icons.delete_sweep, color: Colors.red),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.getCart(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey.shade400,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Your cart is empty 🛒",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Add your favorite products",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            );
          }

          var docs = snapshot.data!.docs;

          double grandTotal = 0;

          for (var d in docs) {
            grandTotal += double.tryParse(d["total"].toString()) ?? 0;
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: docs.length,

                  itemBuilder: (context, index) {
                    var item = docs[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),

                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          // ================= IMAGE =================
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),

                            child: Image.memory(
                              base64Decode(item["image"]),
                              height: 95,
                              width: 95,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 14),

                          // ================= DETAILS =================
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  item["name"],

                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  "Rs ${item["price"]}",

                                  style: TextStyle(
                                    color: primaryPink,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  children: [
                                    // ================= MINUS =================
                                    GestureDetector(
                                      onTap: () {
                                        int qty = item["quantity"];

                                        // quantity 1 sy neeche nhi jayegi

                                        if (qty > 1) {
                                          controller.updateQty(
                                            item["productId"],

                                            qty - 1,

                                            double.parse(
                                              item["price"].toString(),
                                            ),
                                          );
                                        }
                                      },

                                      child: Container(
                                        padding: const EdgeInsets.all(6),

                                        decoration: BoxDecoration(
                                          color: item["quantity"] <= 1
                                              ? Colors.grey.shade200
                                              : primaryPink.withOpacity(0.1),

                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),

                                        child: Icon(
                                          Icons.remove,
                                          color: item["quantity"] <= 1
                                              ? Colors.grey
                                              : primaryPink,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 14),

                                    Text(
                                      item["quantity"].toString(),

                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(width: 14),

                                    // ================= ADD =================
                                    GestureDetector(
                                      onTap: () {
                                        int qty = item["quantity"];

                                        controller.updateQty(
                                          item["productId"],
                                          qty + 1,
                                          double.parse(
                                            item["price"].toString(),
                                          ),
                                        );
                                      },

                                      child: Container(
                                        padding: const EdgeInsets.all(6),

                                        decoration: BoxDecoration(
                                          color: primaryPink,

                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),

                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  "Total: Rs ${item["total"].toStringAsFixed(0)}",

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ================= DELETE =================
                          IconButton(
                            onPressed: () {
                              controller.removeItem(item["productId"]);
                            },

                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // ================= CHECKOUT BAR =================
              Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text(
                          "Grand Total",

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Rs ${grandTotal.toStringAsFixed(0)}",

                          style: TextStyle(
                            fontSize: 24,
                            color: primaryPink,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPink,
                          padding: const EdgeInsets.symmetric(vertical: 15),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        onPressed: () {
                          Get.to(
                            () => CheckoutScreen(
                              cartItems: docs,
                              subtotal: grandTotal,
                            ),
                          );
                        },

                        icon: const Icon(
                          Icons.shopping_bag,
                          color: Colors.white,
                        ),

                        label: const Text(
                          "Proceed To Checkout",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
