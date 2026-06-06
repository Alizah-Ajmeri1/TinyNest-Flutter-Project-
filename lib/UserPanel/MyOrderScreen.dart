import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/OrderController.dart';
import 'package:miniproject/Models/OrderModel.dart';
import 'package:miniproject/UserPanel/LoginScreen.dart';
import 'package:miniproject/UserPanel/OrderDetailScreen.dart';

class MyOrdersScreen extends StatelessWidget {
  MyOrdersScreen({super.key});

  final OrderController controller = Get.put(OrderController());
  final FirebaseAuth auth = FirebaseAuth.instance;

  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    // ================= LOGIN CHECK =================
    if (auth.currentUser == null) {
      return _buildLoginScreen(width);
    }

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "My Orders",
          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: width * 0.05,
          ),
        ),
      ),

      body: StreamBuilder<List<OrderModel>>(
        stream: controller.getUserOrders(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: primaryPink));
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Something went wrong",
                style: TextStyle(color: Colors.red, fontSize: width * 0.04),
              ),
            );
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return _buildEmptyState(width);
          }

          return ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,

            itemBuilder: (context, index) {
              final order = orders[index];

              return GestureDetector(
                onTap: () {
                  Get.to(() => OrderDetailScreen(order: order));
                },

                child: Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(16),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ================= TOP =================
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: primaryPink.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                Icons.shopping_bag_rounded,
                                color: primaryPink,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Order #${_safeOrderId(order.orderId)}",
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: width * 0.042,
                                    ),
                                  ),

                                  Text(
                                    order.userName,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: width * 0.035,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "${order.items.length} Items",
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: width * 0.033,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            _statusChip(order.status, width),
                          ],
                        ),

                        SizedBox(height: width * 0.045),

                        // ================= DETAILS =================
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xfff8f8f8),
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: Column(
                            children: [
                              _infoRow(
                                Icons.payments_rounded,
                                "Total",
                                "Rs ${order.total}",
                                width,
                              ),

                              SizedBox(height: width * 0.03),

                              _infoRow(
                                Icons.phone_rounded,
                                "Phone",
                                order.phone,
                                width,
                              ),
                            ],
                          ),
                        ),

                        // ================= CANCEL =================
                        if (order.status == "Pending")
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),

                                onPressed: () {
                                  controller.cancelOrder(order.orderId);
                                },

                                icon: const Icon(
                                  Icons.cancel_rounded,
                                  color: Colors.white,
                                ),

                                label: const Text(
                                  "Cancel Order",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ================= SAFE ORDER ID =================
  String _safeOrderId(String id) {
    if (id.isEmpty) return "N/A";
    return id.length > 6 ? id.substring(0, 6) : id;
  }

  // ================= EMPTY STATE =================
  Widget _buildEmptyState(double width) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: width * 0.2,
            color: primaryPink,
          ),

          SizedBox(height: width * 0.04),

          const Text(
            "No Orders Yet",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ================= LOGIN SCREEN =================
  Widget _buildLoginScreen(double width) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "My Orders",
          style: TextStyle(color: primaryPink, fontWeight: FontWeight.bold),
        ),
      ),

      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: primaryPink),
          onPressed: () {
            Get.to(LoginScreen());
          },
          child: const Text("Login"),
        ),
      ),
    );
  }

  // ================= STATUS CHIP =================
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: width * 0.03,
        ),
      ),
    );
  }

  // ================= INFO ROW =================
  Widget _infoRow(IconData icon, String title, String value, double width) {
    return Row(
      children: [
        Icon(icon, color: primaryPink, size: width * 0.05),

        SizedBox(width: width * 0.03),

        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: width * 0.035,
            ),
          ),
        ),

        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: width * 0.036,
            ),
          ),
        ),
      ],
    );
  }
}
