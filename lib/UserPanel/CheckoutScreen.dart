import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/UserPanel/HomeScreen.dart';
import '../Controllers/OrderController.dart';
class CheckoutScreen extends StatefulWidget {
  final List<QueryDocumentSnapshot> cartItems;
  final double subtotal;
  const CheckoutScreen({
    super.key,
    required this.cartItems,
    required this.subtotal,
  });
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}
class _CheckoutScreenState extends State<CheckoutScreen> {
  final OrderController orderController = Get.put(OrderController());
  final UIController uiController = Get.find<UIController>();
  final TextEditingController fullName = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController notes = TextEditingController();
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    // ================= DELIVERY CHARGES =================
    double deliveryCharges = 0;
    for (var item in widget.cartItems) {
      deliveryCharges +=
          double.tryParse(
            (item.data() as Map<String, dynamic>).containsKey("deliveryCharges")
                ? item["deliveryCharges"].toString()
                : "0",
          ) ??
          0;
    }

    // ================= GRAND TOTAL =================

    double grandTotal = widget.subtotal + deliveryCharges;

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Checkout",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        iconTheme: const IconThemeData(color: Colors.black),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= DELIVERY INFO =================
            sectionTitle("Delivery Information"),

            const SizedBox(height: 18),

            buildField(
              controller: fullName,
              hint: "Full Name",
              icon: Icons.person,
            ),

            const SizedBox(height: 14),

            buildField(
              controller: phone,
              hint: "Phone Number",
              icon: Icons.phone,
            ),

            const SizedBox(height: 14),

            buildField(
              controller: email,
              hint: "Email Address",
              icon: Icons.email,
            ),

            const SizedBox(height: 14),

            buildField(
              controller: city,
              hint: "City",
              icon: Icons.location_city,
            ),

            const SizedBox(height: 14),

            buildField(
              controller: address,
              hint: "Complete Address",
              icon: Icons.home,
              maxLines: 3,
            ),

            const SizedBox(height: 14),

            buildField(
              controller: notes,
              hint: "Order Notes (Optional)",
              icon: Icons.note_alt_outlined,
              maxLines: 2,
            ),

            const SizedBox(height: 30),

            // ================= PAYMENT METHOD =================
            sectionTitle("Payment Method"),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),

                border: Border.all(color: primaryPink, width: 2),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                  ),
                ],
              ),

              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: primaryPink.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Icon(
                      Icons.payments_outlined,
                      color: primaryPink,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 16),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Cash On Delivery",

                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Pay when your order arrives",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  Icon(Icons.check_circle, color: primaryPink, size: 30),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ================= ORDER ITEMS =================
            sectionTitle("Order Items"),

            const SizedBox(height: 16),

            Column(
              children: widget.cartItems.map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),

                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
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
                          height: 90,
                          width: 90,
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
                              "Quantity: ${item["quantity"]}",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Price: Rs ${item["price"]}",

                              style: TextStyle(
                                color: primaryPink,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Delivery: Rs ${((item.data() as Map<String, dynamic>).containsKey("deliveryCharges")) ? item["deliveryCharges"] : 0}",
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                      ),

                      // ================= TOTAL =================
                      Text(
                        "Rs ${item["total"]}",

                        style: TextStyle(
                          color: primaryPink,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 28),

            // ================= BILL SUMMARY =================
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(
                children: [
                  billRow(
                    "Subtotal",
                    "Rs ${widget.subtotal.toStringAsFixed(0)}",
                  ),

                  const SizedBox(height: 14),

                  billRow(
                    "Delivery Charges",
                    "Rs ${deliveryCharges.toStringAsFixed(0)}",
                  ),

                  const Divider(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Grand Total",

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),

                      Text(
                        "Rs ${grandTotal.toStringAsFixed(0)}",

                        style: TextStyle(
                          color: primaryPink,
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // ================= PLACE ORDER BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPink,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                onPressed: isLoading
                    ? null
                    : () async {
                        if (fullName.text.isEmpty ||
                            phone.text.isEmpty ||
                            city.text.isEmpty ||
                            address.text.isEmpty) {
                          Get.snackbar(
                            "Missing Fields",
                            "Please fill all required fields",
                            backgroundColor: Colors.white,
                          );

                          return;
                        }

                        setState(() {
                          isLoading = true;
                        });

                        List orderItems = widget.cartItems.map((e) {
                          return {
                            "productId": e["productId"],
                            "name": e["name"],
                            "image": e["image"],
                            "price": e["price"],
                            "quantity": e["quantity"],
                            "deliveryCharges":
                                (e.data() as Map<String, dynamic>).containsKey(
                                  "deliveryCharges",
                                )
                                ? e["deliveryCharges"]
                                : 0,
                            "total": e["total"],
                          };
                        }).toList();

                        await orderController.placeOrder(
                          items: orderItems,
                          subtotal: widget.subtotal,
                          deliveryCharges: deliveryCharges,
                          total: grandTotal,
                          address: "${address.text}, ${city.text}",
                          phone: phone.text,
                          userName: fullName.text,
                          email: FirebaseAuth.instance.currentUser!.email!,
                          paymentMethod: "Cash On Delivery",
                        );

                        // ================= CLEAR CART BADGE =================

                        uiController.cartIds.clear();
                        uiController.cartCount.value = 0;

                        setState(() {
                          isLoading = false;
                        });

                        Get.snackbar(
                          "Success ❤️",
                          "Order placed successfully",
                          backgroundColor: Colors.white,
                        );

                        Get.offAll(HomeScreen());
                      },

                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Place Order",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget sectionTitle(String title) {
    return Text(
      title,

      style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
    );
  }

  // ================= INPUT FIELD =================

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,

      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: Icon(icon, color: primaryPink),

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ================= BILL ROW =================

  Widget billRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,

          style: TextStyle(color: Colors.grey.shade700, fontSize: 16),
        ),

        Text(
          value,

          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
