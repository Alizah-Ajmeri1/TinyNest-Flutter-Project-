import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/ContactController.dart';
class AdminContactScreen extends StatelessWidget {
  AdminContactScreen({super.key});
  final ContactController controller =
      Get.put(ContactController());
  final Color primaryPink =
      const Color.fromARGB(255, 243, 92, 130);
  @override
  Widget build(BuildContext context) {
    controller.fetchMessages();
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        iconTheme:
            IconThemeData(color: primaryPink),
        title: Text(
          "Contact Messages",
          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        centerTitle: true,
      ),
      // ================= BODY =================
      body: Obx(() {
        if (controller.contactList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.mark_email_read_outlined,
                  size: 75,
                  color:
                      primaryPink.withOpacity(0.4),
                ),

                const SizedBox(height: 16),

                Text(
                  "No Messages Found",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // ================= TOP HEADER =================

            Container(
              margin: const EdgeInsets.all(16),

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryPink,
                    Colors.pinkAccent,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(24),

                boxShadow: [
                  BoxShadow(
                    color: primaryPink
                        .withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white
                          .withOpacity(0.18),

                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),
                    ),

                    child: const Icon(
                      Icons.email_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [
                        const Text(
                          "Customer Messages",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "${controller.contactList.length} total messages",
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ================= MESSAGE LIST =================

            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),

                itemCount:
                    controller.contactList.length,

                itemBuilder: (context, index) {
                  final msg =
                      controller.contactList[index];

                  return Container(
                    margin:
                        const EdgeInsets.only(
                      bottom: 16,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        24,
                      ),

                      border: Border.all(
                        color: msg.isRead
                            ? Colors.grey
                                .shade200
                            : primaryPink
                                .withOpacity(0.45),
                        width: 1.2,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 10,
                          offset:
                              const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding:
                          const EdgeInsets.all(18),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [
                          // ================= TOP ROW =================

                          Row(
                            children: [
                              CircleAvatar(
                                radius: 26,

                                backgroundColor:
                                    msg.isRead
                                        ? Colors
                                            .grey
                                            .shade100
                                        : primaryPink
                                            .withOpacity(
                                            0.12,
                                          ),

                                child: Text(
                                  msg.name[0]
                                      .toUpperCase(),

                                  style: TextStyle(
                                    color:
                                        primaryPink,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                  width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [
                                    Text(
                                      msg.name,

                                      style:
                                          const TextStyle(
                                        fontSize:
                                            17,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            4),

                                    Row(
                                      children: [
                                        Icon(
                                          Icons
                                              .email_outlined,
                                          size:
                                              16,
                                          color: Colors
                                              .grey,
                                        ),

                                        const SizedBox(
                                            width:
                                                5),

                                        Expanded(
                                          child:
                                              Text(
                                            msg.email,

                                            overflow:
                                                TextOverflow.ellipsis,

                                            style:
                                                TextStyle(
                                              color: Colors
                                                  .grey
                                                  .shade700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // ================= BADGE =================

                              Container(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal:
                                      12,
                                  vertical:
                                      6,
                                ),

                                decoration:
                                    BoxDecoration(
                                  color: msg
                                          .isRead
                                      ? Colors
                                          .green
                                      : Colors
                                          .red,

                                  borderRadius:
                                      BorderRadius.circular(
                                    30,
                                  ),
                                ),

                                child: Text(
                                  msg.isRead
                                      ? "Read"
                                      : "New",

                                  style:
                                      const TextStyle(
                                    color:
                                        Colors
                                            .white,
                                    fontSize:
                                        12,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height: 18),

                          // ================= MESSAGE BOX =================

                          Container(
                            width: double.infinity,

                            padding:
                                const EdgeInsets.all(
                              14,
                            ),

                            decoration:
                                BoxDecoration(
                              color: const Color(
                                0xfff8f8fa,
                              ),

                              borderRadius:
                                  BorderRadius.circular(
                                18,
                              ),
                            ),

                            child: Text(
                              msg.message,

                              style:
                                  TextStyle(
                                height: 1.5,
                                fontSize: 14,
                                color: Colors
                                    .grey
                                    .shade800,
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 18),

                          // ================= BUTTONS =================

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .end,

                            children: [
                              // DELETE BUTTON

                              Container(
                                decoration:
                                    BoxDecoration(
                                  color: Colors
                                      .red
                                      .withOpacity(
                                    0.1,
                                  ),

                                  borderRadius:
                                      BorderRadius.circular(
                                    14,
                                  ),
                                ),

                                child: IconButton(
                                  icon:
                                      const Icon(
                                    Icons
                                        .delete_rounded,
                                    color:
                                        Colors
                                            .red,
                                  ),

                                  onPressed:
                                      () {
                                    controller
                                        .deleteMessage(
                                      msg.id!,
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(
                                  width: 10),

                              // MARK AS READ BUTTON

                              ElevatedButton.icon(
                                style:
                                    ElevatedButton.styleFrom(
                                  backgroundColor:
                                      primaryPink,

                                  elevation: 0,

                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal:
                                        18,
                                    vertical:
                                        12,
                                  ),

                                  shape:
                                      RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(
                                      14,
                                    ),
                                  ),
                                ),

                                onPressed:
                                    () {
                                  controller
                                      .markAsRead(
                                    msg.id!,
                                  );
                                },

                                icon: const Icon(
                                  Icons
                                      .done_all_rounded,
                                  color: Colors
                                      .white,
                                  size: 18,
                                ),

                                label: Text(
                                  msg.isRead
                                      ? "Viewed"
                                      : "Mark Read",

                                  style:
                                      const TextStyle(
                                    color: Colors
                                        .white,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}