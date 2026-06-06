import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:miniproject/UserPanel/EditOrderDetailScreen.dart';
import 'package:miniproject/UserPanel/OrderTrackingScreen.dart';
class OrderDetailScreen extends StatelessWidget {
  final dynamic order;
  const OrderDetailScreen({super.key, required this.order});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "Order Details",
          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: width * 0.05,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("orders")
            .doc(order.orderId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("Order not found"));
          }

          final updatedOrder =
              (snapshot.data!.data() as Map<String, dynamic>?) ?? {};
              
          final String userName = updatedOrder["userName"] ?? "Unknown User";

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= ORDER CARD =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Order #${updatedOrder["orderId"].toString().substring(0, 6)}",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.045,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          _statusChip(updatedOrder["status"], width),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // 🔥 USERNAME ADDED HERE
                      Text(
                        "Customer: $userName",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: width * 0.038,
                          color: Colors.grey.shade700,
                        ),
                      ),

                      const SizedBox(height: 18),

                      orderInfoTile(
                        Icons.phone,
                        "Phone",
                        updatedOrder["phone"] ?? "",
                        width,
                        primaryPink,
                      ),

                      const SizedBox(height: 14),

                      orderInfoTile(
                        Icons.email_outlined,
                        "Email",
                        updatedOrder["email"] ?? "",
                        width,
                        primaryPink,
                      ),

                      const SizedBox(height: 14),

                      orderInfoTile(
                        Icons.location_on_outlined,
                        "Address",
                        updatedOrder["address"] ?? "",
                        width,
                        primaryPink,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ================= EDIT BUTTON =================
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (updatedOrder["status"] == "Pending") {
                        Get.to(() => EditOrderScreen(order: updatedOrder));
                      } else {
                        Get.snackbar(
                          "Not Allowed",
                          "Contact admin to change order details",
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },

                    icon: Icon(Icons.edit_rounded, color: primaryPink),

                    label: Text(
                      "Edit Order Details",
                      style: TextStyle(
                        color: primaryPink,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.038,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                Text(
                  "Ordered Items",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.05,
                  ),
                ),

                const SizedBox(height: 14),

                ...(updatedOrder["items"] as List).map<Widget>((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                    ),

                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.memory(
                            base64Decode(item["image"]),
                            height: width * 0.22,
                            width: width * 0.22,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["name"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.040,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text("Qty: ${item["quantity"]}"),

                              const SizedBox(height: 8),

                              Text(
                                "Rs ${item["total"]}",
                                style: TextStyle(
                                  color: primaryPink,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: primaryPink,
                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Text(
                    "Grand Total: Rs ${updatedOrder["total"]}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ================= TRACK BUTTON =================
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.to(
                        () => OrderTrackingScreen(
                          status: updatedOrder["status"],
                          trackingId: updatedOrder["trackingId"],
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.local_shipping_rounded,
                      color: Colors.white,
                    ),
                    label: Text(
                      "Track Order",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.040,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: primaryPink,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // ================= TRACKING ID =================
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryPink, const Color(0xffff9ebb)],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: primaryPink.withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_shipping_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Tracking ID",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: width * 0.032,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              updatedOrder["trackingId"],
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontSize: width * 0.042,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Material(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            Clipboard.setData(
                              ClipboardData(text: updatedOrder["trackingId"]),
                            );
                            Get.snackbar(
                              "Copied",
                              "Tracking ID copied successfully",
                              backgroundColor: Colors.transparent,
                              colorText: Colors.black,
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(
                              Icons.copy_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statusChip(String status, double width) {
    Color color;

    switch (status) {
      case "Pending":
        color = Colors.orange;
        break;
      case "Shipped":
        color = Colors.blue;
        break;
      case "Delivered":
        color = Colors.green;
        break;
      case "Cancelled":
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget orderInfoTile(
    IconData icon,
    String title,
    String value,
    double width,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 10),
        Text("$title: "),
        Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
