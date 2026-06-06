import 'package:flutter/material.dart';
import 'package:get/get.dart';
class OrderTrackingScreen extends StatefulWidget {
  final String status;
final String trackingId;
OrderTrackingScreen({
  super.key,
  required this.status,
  required this.trackingId,
});
  @override
  State<OrderTrackingScreen> createState() =>
      OrderTrackingScreenState();
}
class OrderTrackingScreenState
    extends State<OrderTrackingScreen> {
  final TextEditingController trackingController =
      TextEditingController();
  final Color primaryPink =
      const Color.fromARGB(255, 243, 92, 130);
  bool isVerified = false;
  final List<Map<String, dynamic>> steps = [
    {
      "title": "Pending",
      "icon": Icons.access_time_rounded,
    },
    {
      "title": "Confirmed",
      "icon": Icons.verified_rounded,
    },
    {
      "title": "Packed",
      "icon": Icons.inventory_2_rounded,
    },
    {
      "title": "Shipped",
      "icon": Icons.local_shipping_rounded,
    },

    {
      "title": "Delivered",
      "icon": Icons.check_circle_rounded,
    },
  ];

  int getCurrentIndex() {
    return steps.indexWhere(
      (e) => e["title"] == widget.status,
    );
  }

  void verifyTrackingId() {
    if (trackingController.text.trim() ==
        widget.trackingId) {
      setState(() {
        isVerified = true;
      });

      Get.snackbar(
        "Success",
        "Tracking ID verified",

        backgroundColor: Colors.transparent,
        colorText: Colors.black,

        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        "Invalid ID",
        "Tracking ID does not match",

        backgroundColor: Colors.red,
        colorText: Colors.white,

        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    int current = getCurrentIndex();

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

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
          "Track Order",

          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: width * 0.05,
          ),
        ),
      ),

      // ================= BODY =================

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // ================= HEADER CARD =================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryPink,
                    const Color(0xffff9ebb),
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(28),

                boxShadow: [
                  BoxShadow(
                    color:
                        primaryPink.withOpacity(0.28),
                    blurRadius: 14,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          Colors.white.withOpacity(
                        0.15,
                      ),
                    ),

                    child: Icon(
                      Icons.local_shipping_rounded,
                      color: Colors.white,
                      size: width * 0.12,
                    ),
                  ),

                  SizedBox(height: width * 0.04),

                  Text(
                    "Track Your Order",

                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.055,
                    ),
                  ),

                  SizedBox(height: width * 0.02),

                  Text(
                    "Enter your tracking ID to see live order progress.",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: width * 0.035,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: width * 0.07),

            // ================= TRACKING INPUT =================

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(
                      0.05,
                    ),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  Text(
                    "Tracking ID",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.042,
                    ),
                  ),

                  SizedBox(height: width * 0.03),

                  TextField(
                    controller: trackingController,

                    decoration: InputDecoration(
                      hintText:
                          "Enter Tracking ID",

                      prefixIcon: Icon(
                        Icons.qr_code_rounded,
                        color: primaryPink,
                      ),

                      filled: true,
                      fillColor:
                          const Color(0xfff6f7fb),

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),

                        borderSide: BorderSide.none,
                      ),

                      enabledBorder:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),

                        borderSide: BorderSide.none,
                      ),

                      focusedBorder:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),

                        borderSide: BorderSide(
                          color: primaryPink,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: width * 0.05),

                  SizedBox(
                    width: double.infinity,
                    height: 52,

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
                            18,
                          ),
                        ),
                      ),

                      onPressed: verifyTrackingId,

                      icon: const Icon(
                        Icons.search_rounded,
                        color: Colors.white,
                      ),

                      label: Text(
                        "Track Order",

                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                              FontWeight.bold,
                          fontSize:
                              width * 0.040,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: width * 0.07),

            // ================= TIMELINE =================

            if (isVerified)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withOpacity(
                        0.05,
                      ),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.timeline_rounded,
                          color: primaryPink,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          "Order Timeline",

                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                            fontSize:
                                width * 0.045,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: width * 0.06),

                    ListView.builder(
                      shrinkWrap: true,

                      physics:
                          const NeverScrollableScrollPhysics(),

                      itemCount: steps.length,

                      itemBuilder:
                          (context, index) {
                        bool isDone =
                            index < current;

                        bool isActive =
                            index == current;

                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [
                              // LEFT SIDE

                              Column(
                                children: [
                                  AnimatedContainer(
                                    duration:
                                        const Duration(
                                      milliseconds:
                                          400,
                                    ),

                                    height: 52,
                                    width: 52,

                                    decoration:
                                        BoxDecoration(
                                      shape:
                                          BoxShape
                                              .circle,

                                      color: isDone ||
                                              isActive
                                          ? primaryPink
                                          : Colors
                                              .grey
                                              .shade300,

                                      boxShadow: [
                                        if (isActive)
                                          BoxShadow(
                                            color:
                                                primaryPink
                                                    .withOpacity(
                                              0.35,
                                            ),
                                            blurRadius:
                                                12,
                                          ),
                                      ],
                                    ),

                                    child: Icon(
                                      steps[index]
                                          ["icon"],

                                      color:
                                          Colors
                                              .white,
                                    ),
                                  ),

                                  if (index !=
                                      steps
                                              .length -
                                          1)
                                    Container(
                                      width: 3,
                                      height: 65,

                                      color: isDone
                                          ? primaryPink
                                          : Colors
                                              .grey
                                              .shade300,
                                    ),
                                ],
                              ),

                              const SizedBox(
                                  width: 16),

                              // RIGHT SIDE

                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(
                                    top: 8,
                                  ),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [
                                      Text(
                                        steps[index]
                                            ["title"],

                                        overflow:
                                            TextOverflow
                                                .ellipsis,

                                        style:
                                            TextStyle(
                                          fontWeight:
                                              isActive
                                                  ? FontWeight
                                                      .bold
                                                  : FontWeight
                                                      .w500,

                                          color: isDone ||
                                                  isActive
                                              ? primaryPink
                                              : Colors
                                                  .grey,

                                          fontSize:
                                              width *
                                                  0.042,
                                        ),
                                      ),

                                      SizedBox(
                                        height:
                                            width *
                                                0.015,
                                      ),

                                      Text(
                                        isActive
                                            ? "Currently in progress"
                                            : isDone
                                            ? "Completed successfully"
                                            : "Waiting for update",

                                        style:
                                            TextStyle(
                                          color: Colors
                                              .grey
                                              .shade600,

                                          fontSize:
                                              width *
                                                  0.032,

                                          height:
                                              1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}