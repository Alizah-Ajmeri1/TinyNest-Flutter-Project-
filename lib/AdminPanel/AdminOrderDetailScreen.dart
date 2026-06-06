import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../Controllers/OrderController.dart';
import '../Models/OrderModel.dart';
class AdminOrderDetailScreen extends StatefulWidget {
  final OrderModel order;
  const AdminOrderDetailScreen({
    super.key,
    required this.order,
  });
  @override
  State<AdminOrderDetailScreen> createState() =>
      _AdminOrderDetailScreenState();
}
class _AdminOrderDetailScreenState
    extends State<AdminOrderDetailScreen> {
  final OrderController controller =
      Get.find<OrderController>();
  final TextEditingController noteController =
      TextEditingController();
  final TextEditingController addressController =
      TextEditingController();
  final TextEditingController phoneController =
      TextEditingController();
  final TextEditingController emailController =
      TextEditingController();
  final Color primaryPink =
      const Color.fromARGB(255, 243, 92, 130);
  String selectedStatus = "Pending";

  @override
  void initState() {
    super.initState();

    selectedStatus = widget.order.status;

    noteController.text =
        widget.order.adminNote;

    addressController.text =
        widget.order.address;

    phoneController.text =
        widget.order.phone;

    emailController.text =
        widget.order.email;
  }

  @override
  Widget build(BuildContext context) {
    final width =
        MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor:
          const Color(0xfff5f7fb),

      // ================= APPBAR =================

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,

        centerTitle: true,

        iconTheme: IconThemeData(
          color: primaryPink,
        ),

        title: Text(
          "Order Details",

          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: width * 0.05,
          ),
        ),
      ),

      // ================= BODY =================

      body: SingleChildScrollView(
        physics:
            const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            // ================= BEAUTIFUL HEADER =================

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryPink,
                    const Color(0xffff9ebb),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                borderRadius:
                    BorderRadius.circular(30),

                boxShadow: [
                  BoxShadow(
                    color:
                        primaryPink.withOpacity(
                      0.30,
                    ),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Column(
                children: [
                  // USER IMAGE

                  Container(
                    padding:
                        const EdgeInsets.all(4),

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            Colors.white.withOpacity(
                          0.5,
                        ),
                        width: 2,
                      ),
                    ),

                    child: CircleAvatar(
                      radius: 38,

                      backgroundColor:
                          Colors.white,

                      child: Text(
                        widget.order.userName
                                .isNotEmpty
                            ? widget.order.userName[0]
                                .toUpperCase()
                            : "U",

                        style: TextStyle(
                          color: primaryPink,
                          fontSize: 30,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    widget.order.userName,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize:
                          width * 0.055,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    widget.order.email,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize:
                          width * 0.034,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // STATUS CHIP

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(
                        0.18,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                        30,
                      ),
                    ),

                    child: Row(
                      mainAxisSize:
                          MainAxisSize.min,

                      children: [
                        const Icon(
                          Icons.local_shipping,
                          color: Colors.white,
                          size: 18,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          selectedStatus,

                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= ORDER INFO =================

            sectionTitle("Order Information"),

            const SizedBox(height: 14),

            modernCard(
              child: Column(
                children: [
                  infoRow(
                    Icons.receipt_long_rounded,
                    "Order ID",
                    widget.order.orderId,
                  ),

                  infoRow(
                    Icons.qr_code_rounded,
                    "Tracking ID",
                    widget.order.trackingId,
                    copy: true,
                  ),

                  infoRow(
                    Icons.payments_rounded,
                    "Payment Method",
                    widget.order.paymentMethod,
                  ),

                  infoRow(
                    Icons.shopping_bag_rounded,
                    "Total Items",
                    "${widget.order.items.length}",
                  ),

                  infoRow(
                    Icons.payment_rounded,
                    "Grand Total",
                    "Rs ${widget.order.total}",
                    highlight: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= CUSTOMER DETAILS =================

            sectionTitle("Customer Information"),

            const SizedBox(height: 14),

            modernCard(
              child: Column(
                children: [
                  // USER NAME

                  customField(
                    controller:
                        TextEditingController(
                      text:
                          widget.order.userName,
                    ),

                    label: "Customer Name",

                    icon:
                        Icons.person_rounded,

                    readOnly: true,
                  ),

                  const SizedBox(height: 16),

                  customField(
                    controller:
                        addressController,

                    label: "Address",

                    icon: Icons
                        .location_on_outlined,

                    maxLines: 2,
                  ),

                  const SizedBox(height: 16),

                  customField(
                    controller:
                        phoneController,

                    label: "Phone Number",

                    icon:
                        Icons.phone_rounded,
                  ),

                  const SizedBox(height: 16),

                  customField(
                    controller:
                        emailController,

                    label: "Email Address",

                    icon:
                        Icons.email_outlined,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= STATUS UPDATE =================

            sectionTitle("Update Order Status"),

            const SizedBox(height: 14),

            modernCard(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedStatus,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),

                  isExpanded: true,

                  items: [
                    "Pending",
                    "Confirmed",
                    "Packed",
                    "Shipped",
                    "Delivered",
                    "Cancelled",
                  ]
                      .map(
                        (e) =>
                            DropdownMenuItem(
                          value: e,

                          child: Row(
                            children: [
                              Icon(
                                getStatusIcon(e),
                                color:
                                    getStatusColor(
                                  e,
                                ),
                                size: 20,
                              ),

                              const SizedBox(
                                  width: 10),

                              Text(
                                e,
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedStatus =
                          value!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= ADMIN NOTE =================

            sectionTitle("Admin Notes"),

            const SizedBox(height: 14),

            modernCard(
              child: TextField(
                controller: noteController,

                maxLines: 5,

                decoration: InputDecoration(
                  hintText:
                      "Write important notes about this order...",

                  border: InputBorder.none,

                  hintStyle: TextStyle(
                    color:
                        Colors.grey.shade500,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= ORDER ITEMS =================

            sectionTitle("Ordered Items"),

            const SizedBox(height: 14),

            ...widget.order.items.map(
              (item) {
                return Container(
                  margin:
                      const EdgeInsets.only(
                    bottom: 16,
                  ),

                  padding:
                      const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      26,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [
                      // IMAGE

                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),

                        child: Image.memory(
                          base64Decode(
                              item["image"]),

                          height: 95,
                          width: 95,

                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 14),

                      // DETAILS

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [
                            Text(
                              item["name"],

                              maxLines: 2,

                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight
                                        .bold,

                                fontSize: 16,
                                height: 1.4,
                              ),
                            ),

                            const SizedBox(
                                height: 12),

                            Row(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets
                                          .symmetric(
                                    horizontal:
                                        12,
                                    vertical: 6,
                                  ),

                                  decoration:
                                      BoxDecoration(
                                    color: primaryPink
                                        .withOpacity(
                                      0.12,
                                    ),

                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                      12,
                                    ),
                                  ),

                                  child: Text(
                                    "Qty: ${item["quantity"]}",

                                    style:
                                        TextStyle(
                                      color:
                                          primaryPink,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                Text(
                                  "Rs ${item["total"]}",

                                  style:
                                      TextStyle(
                                    color:
                                        primaryPink,

                                    fontWeight:
                                        FontWeight
                                            .bold,

                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 28),

            // ================= SAVE BUTTON =================

            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton.icon(
                style:
                    ElevatedButton.styleFrom(
                  backgroundColor:
                      primaryPink,

                  elevation: 0,

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                ),

                onPressed: () async {
                  await controller
                      .updateOrderStatus(
                    orderId:
                        widget.order.orderId,

                    newStatus:
                        selectedStatus,

                    userEmail:
                        emailController.text,

                    userName:
                        widget.order.userName,

                    total:
                        widget.order.total,

                    trackingId: widget
                        .order.trackingId,
                  );

                  await controller
                      .firestore
                      .collection("orders")
                      .doc(widget.order.orderId)
                      .update({
                    "address":
                        addressController.text,

                    "phone":
                        phoneController.text,

                    "email":
                        emailController.text,

                    "adminNote":
                        noteController.text,
                  });

                  Get.snackbar(
                    "Success",
                    "Order updated successfully",

                    backgroundColor:
                        Colors.pinkAccent,

                    colorText:
                        Colors.white,
                  );
                },

                icon: const Icon(
                  Icons.save_rounded,
                  color: Colors.white,
                ),

                label: const Text(
                  "Save Changes",

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ================= MODERN CARD =================

  Widget modernCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(26),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.04),
            blurRadius: 12,
          ),
        ],
      ),

      child: child,
    );
  }

  // ================= SECTION TITLE =================

  Widget sectionTitle(String title) {
    return Text(
      title,

      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ================= INFO ROW =================

  Widget infoRow(
    IconData icon,
    String title,
    String value, {
    bool copy = false,
    bool highlight = false,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 18),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          Container(
            padding:
                const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color:
                  primaryPink.withOpacity(
                0.10,
              ),

              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(
              icon,
              color: primaryPink,
              size: 20,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    color:
                        Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,

                  style: TextStyle(
                    fontWeight:
                        FontWeight.w600,

                    fontSize:
                        highlight ? 18 : 15,

                    color: highlight
                        ? primaryPink
                        : Colors.black,
                  ),
                ),
              ],
            ),
          ),

          if (copy)
            IconButton(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(
                    text: value,
                  ),
                );

                Get.snackbar(
                  "Copied",
                  "Tracking ID copied",
                );
              },

              icon: Icon(
                Icons.copy_rounded,
                color: primaryPink,
              ),
            ),
        ],
      ),
    );
  }

  // ================= CUSTOM FIELD =================

  Widget customField({
    required TextEditingController
        controller,

    required String label,

    required IconData icon,

    int maxLines = 1,

    bool readOnly = false,
  }) {
    return TextField(
      controller: controller,

      maxLines: maxLines,

      readOnly: readOnly,

      decoration: InputDecoration(
        labelText: label,

        prefixIcon: Icon(
          icon,
          color: primaryPink,
        ),

        filled: true,

        fillColor:
            const Color(0xfff6f7fb),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(18),

          borderSide: BorderSide(
            color: primaryPink,
          ),
        ),
      ),
    );
  }

  // ================= STATUS COLOR =================

  Color getStatusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange;

      case "Confirmed":
        return Colors.blue;

      case "Packed":
        return Colors.deepPurple;

      case "Shipped":
        return Colors.indigo;

      case "Delivered":
        return Colors.green;

      case "Cancelled":
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  // ================= STATUS ICON =================

  IconData getStatusIcon(String status) {
    switch (status) {
      case "Pending":
        return Icons.access_time_rounded;

      case "Confirmed":
        return Icons.verified_rounded;

      case "Packed":
        return Icons.inventory_2_rounded;

      case "Shipped":
        return Icons.local_shipping_rounded;

      case "Delivered":
        return Icons.check_circle_rounded;

      case "Cancelled":
        return Icons.cancel_rounded;

      default:
        return Icons.info_outline;
    }
  }
}