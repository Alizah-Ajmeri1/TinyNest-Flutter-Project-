import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/OrderController.dart';
class EditOrderScreen extends StatefulWidget {
  final dynamic order;
  const EditOrderScreen({super.key, required this.order});
  @override
  State<EditOrderScreen> createState() => _EditOrderScreenState();
}
class _EditOrderScreenState extends State<EditOrderScreen> {
  final formKey = GlobalKey<FormState>();
  final OrderController controller = Get.find();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    addressController.text = widget.order["address"] ?? "";
    phoneController.text = widget.order["phone"] ?? "";
    emailController.text = widget.order["email"] ?? "";
  }
  // ================= UPDATE ORDER =================
  Future<void> updateOrder() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    // ONLY PENDING ORDER CAN EDIT
    if (widget.order["status"] != "Pending") {
      Get.snackbar(
        "Not Allowed",
        "Order already ${widget.order["status"]}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      // ================= FIRESTORE UPDATE =================

      await controller.updateOrder(
        orderId: widget.order["orderId"],
        address: addressController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
      );

      // ================= UPDATE LOCAL DATA =================

      widget.order["address"] = addressController.text.trim();

      widget.order["phone"] = phoneController.text.trim();

      widget.order["email"] = emailController.text.trim();

      // ================= SUCCESS =================

      Get.snackbar(
        "Success",
        "Order updated successfully",
        backgroundColor: Colors.transparent,
        colorText: Colors.black,
      );

      // ================= RETURN UPDATED ORDER =================

      Get.back(result: widget.order);
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        iconTheme: IconThemeData(color: primaryPink),

        title: Text(
          "Edit Order",

          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: width * 0.05,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Form(
          key: formKey,

          child: Column(
            children: [
              // ================= WARNING =================
              if (widget.order["status"] != "Pending")
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(14),

                  margin: const EdgeInsets.only(bottom: 18),

                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.10),

                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Text(
                    "Editing disabled because order is ${widget.order["status"]}",

                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

              // ================= ADDRESS =================
              buildField(
                controller: addressController,
                label: "Address",
                icon: Icons.location_on_outlined,
                maxLines: 3,
                enabled: widget.order["status"] == "Pending",
              ),

              const SizedBox(height: 18),

              // ================= PHONE =================
              buildField(
                controller: phoneController,
                label: "Phone Number",
                icon: Icons.phone_outlined,
                enabled: widget.order["status"] == "Pending",
              ),

              const SizedBox(height: 18),

              // ================= EMAIL =================
              buildField(
                controller: emailController,
                label: "Email",
                icon: Icons.email_outlined,
                enabled: widget.order["status"] == "Pending",
              ),

              const SizedBox(height: 35),

              // ================= BUTTON =================
              SizedBox(
                width: double.infinity,
                height: 56,

                child: ElevatedButton(
                  onPressed: (isLoading || widget.order["status"] != "Pending")
                      ? null
                      : updateOrder,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPink,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  child: isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,

                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          "Update Order",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: width * 0.040,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= FIELD =================

  Widget buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool enabled = true,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      maxLines: maxLines,

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Required Field";
        }

        return null;
      },

      decoration: InputDecoration(
        filled: true,

        fillColor: enabled ? Colors.white : Colors.grey.shade200,

        labelText: label,

        prefixIcon: Icon(icon, color: primaryPink),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide(color: primaryPink, width: 1.5),
        ),
      ),
    );
  }
}
