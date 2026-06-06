import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/OrderController.dart';
import '../Models/OrderModel.dart';
import 'AdminOrderDetailScreen.dart';
class AdminOrderListScreen extends StatefulWidget {
  const AdminOrderListScreen({super.key});
  @override
  State<AdminOrderListScreen> createState() => _AdminOrderListScreenState();
}
class _AdminOrderListScreenState extends State<AdminOrderListScreen> {
  final OrderController controller = Get.put(OrderController());
  final TextEditingController searchController = TextEditingController();
  final Color primaryPink = const Color(0xfff35c82);
  String selectedStatus = "All";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),
      // ================= APPBAR =================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: primaryPink,
        centerTitle: true,
        title: const Text(
          "Order List",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      // ================= BODY =================
      body: Column(
        children: [
          // ================= TOP HEADER =================
          Container(
            margin: const EdgeInsets.all(16),

            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xfff35c82), Color(0xffff8fab)],
              ),

              borderRadius: BorderRadius.circular(32),

              boxShadow: [
                BoxShadow(
                  color: primaryPink.withOpacity(0.25),

                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Column(
              children: [
                // ================= SEARCH =================
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: TextField(
                    controller: searchController,

                    onChanged: (value) {
                      setState(() {});
                    },

                    decoration: InputDecoration(
                      hintText: "Search order or customer",

                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: primaryPink,
                      ),

                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                searchController.clear();

                                setState(() {});
                              },

                              icon: const Icon(Icons.close_rounded),
                            )
                          : null,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),

                        borderSide: BorderSide.none,
                      ),

                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // ================= FILTERS =================
                SizedBox(
                  height: 45,

                  child: ListView(
                    scrollDirection: Axis.horizontal,

                    children: [
                      buildFilterChip("All"),
                      buildFilterChip("Pending"),
                      buildFilterChip("Confirmed"),
                      buildFilterChip("Packed"),
                      buildFilterChip("Shipped"),
                      buildFilterChip("Delivered"),
                      buildFilterChip("Cancelled"),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ================= ORDER LIST =================
          Expanded(
            child: StreamBuilder<List<OrderModel>>(
              stream: controller.getAllOrdersStream(),

              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(color: primaryPink),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 90,
                          color: Colors.grey.shade400,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "No Orders Found",

                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                List<OrderModel> orders = snapshot.data!;

                // ================= SEARCH FILTER =================

                if (searchController.text.trim().isNotEmpty) {
                  orders = orders.where((order) {
                    return order.orderId.toLowerCase().contains(
                          searchController.text.toLowerCase(),
                        ) ||
                        order.userName.toLowerCase().contains(
                          searchController.text.toLowerCase(),
                        );
                  }).toList();
                }

                // ================= STATUS FILTER =================

                if (selectedStatus != "All") {
                  orders = orders.where((order) {
                    return order.status == selectedStatus;
                  }).toList();
                }

                // ================= EMPTY AFTER FILTER =================

                if (orders.isEmpty) {
                  return const Center(child: Text("No matching orders found"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  itemCount: orders.length,

                  itemBuilder: (context, index) {
                    final order = orders[index];

                    // ================= FIX RANGE ERROR =================

                    String firstLetter = "U";

                    if (order.userName.trim().isNotEmpty) {
                      firstLetter = order.userName[0].toUpperCase();
                    }

                    return GestureDetector(
                      onTap: () {
                        Get.to(() => AdminOrderDetailScreen(order: order));
                      },

                      child: Container(
                        margin: const EdgeInsets.only(bottom: 18),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(30),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),

                              blurRadius: 14,

                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            // ================= TOP =================
                            Container(
                              padding: const EdgeInsets.all(18),

                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    primaryPink.withOpacity(0.12),

                                    Colors.white,
                                  ],
                                ),

                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(30),

                                  topRight: Radius.circular(30),
                                ),
                              ),

                              child: Row(
                                children: [
                                  // ================= AVATAR =================
                                  Container(
                                    height: 60,
                                    width: 60,

                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xfff35c82),
                                          Color(0xffff8fab),
                                        ],
                                      ),

                                      borderRadius: BorderRadius.circular(20),
                                    ),

                                    child: Center(
                                      child: Text(
                                        firstLetter,

                                        style: const TextStyle(
                                          color: Colors.white,

                                          fontWeight: FontWeight.bold,

                                          fontSize: 24,
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 14),

                                  // ================= USER INFO =================
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          order.userName.trim().isEmpty
                                              ? "Unknown User"
                                              : order.userName,

                                          overflow: TextOverflow.ellipsis,

                                          style: const TextStyle(
                                            fontSize: 17,

                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          "Order #${order.orderId.substring(0, 6)}",

                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  statusChip(order.status),
                                ],
                              ),
                            ),

                            // ================= BODY =================
                            Padding(
                              padding: const EdgeInsets.all(18),

                              child: Column(
                                children: [
                                  infoRow(Icons.phone, order.phone),

                                  const SizedBox(height: 14),

                                  infoRow(Icons.email_rounded, order.email),

                                  const SizedBox(height: 14),

                                  infoRow(
                                    Icons.local_shipping_rounded,
                                    order.trackingId,
                                  ),

                                  const SizedBox(height: 14),

                                  infoRow(Icons.payments, order.paymentMethod),

                                  const SizedBox(height: 18),

                                  Container(
                                    padding: const EdgeInsets.all(16),

                                    decoration: BoxDecoration(
                                      color: const Color(0xfff5f7fb),

                                      borderRadius: BorderRadius.circular(20),
                                    ),

                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,

                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [
                                            Text(
                                              "Items",

                                              style: TextStyle(
                                                color: Colors.grey.shade600,
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              "${order.items.length}",

                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,

                                                fontSize: 18,
                                              ),
                                            ),
                                          ],
                                        ),

                                        Container(
                                          width: 1,
                                          height: 40,
                                          color: Colors.grey.shade300,
                                        ),

                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,

                                          children: [
                                            Text(
                                              "Total",

                                              style: TextStyle(
                                                color: Colors.grey.shade600,
                                              ),
                                            ),

                                            const SizedBox(height: 4),

                                            Text(
                                              "Rs ${order.total}",

                                              style: TextStyle(
                                                color: primaryPink,

                                                fontWeight: FontWeight.bold,

                                                fontSize: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_rounded,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      Get.defaultDialog(
                                        title: "Delete Order",
                                        middleText:
                                            "Are you sure you want to delete this order?",
                                        textCancel: "No",
                                        textConfirm: "Yes",
                                        confirmTextColor: Colors.white,
                                        onConfirm: () {
                                          controller.deleteOrder(order.orderId);
                                          Get.back();
                                        },
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 18),

                                  // ================= BUTTON =================
                                  SizedBox(
                                    width: double.infinity,
                                    height: 52,

                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        Get.to(
                                          () => AdminOrderDetailScreen(
                                            order: order,
                                          ),
                                        );
                                      },

                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,

                                        backgroundColor: primaryPink,

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                      ),

                                      icon: const Icon(
                                        Icons.visibility_rounded,

                                        color: Colors.white,
                                      ),

                                      label: const Text(
                                        "View Details",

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
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= FILTER CHIP =================

  Widget buildFilterChip(String text) {
    bool isSelected = selectedStatus == text;

    return Padding(
      padding: const EdgeInsets.only(right: 10),

      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedStatus = text;
          });
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),

          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.15),

            borderRadius: BorderRadius.circular(30),

            border: Border.all(color: Colors.white24),
          ),

          child: Text(
            text,

            style: TextStyle(
              color: isSelected ? primaryPink : Colors.white,

              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ================= STATUS CHIP =================

  Widget statusChip(String status) {
    Color color;

    switch (status) {
      case "Pending":
        color = Colors.orange;
        break;

      case "Confirmed":
        color = Colors.blue;
        break;

      case "Packed":
        color = Colors.deepPurple;
        break;

      case "Shipped":
        color = Colors.indigo;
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
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

      decoration: BoxDecoration(
        color: color.withOpacity(0.12),

        borderRadius: BorderRadius.circular(30),

        border: Border.all(color: color.withOpacity(0.20)),
      ),

      child: Text(
        status,

        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ================= INFO ROW =================

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: primaryPink.withOpacity(0.10),

            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(icon, size: 18, color: primaryPink),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            text,

            overflow: TextOverflow.ellipsis,

            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
