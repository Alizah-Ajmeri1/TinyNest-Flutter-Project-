import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../Controllers/ContactController.dart';
class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});
  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}
class _ContactUsScreenState extends State<ContactUsScreen> {
  final ContactController controller = Get.put(ContactController());
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController message = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  final user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "Contact Us",
          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const SizedBox(height: 10),

            // ================= HEADER ICON (IMPROVED) =================
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryPink.withOpacity(0.8),
                    primaryPink.withOpacity(0.3),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: primaryPink.withOpacity(0.2),
                    blurRadius: 20,
                  )
                ],
              ),
              child: const Icon(
                Icons.support_agent,
                size: 50,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            // ================= FORM CARD =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    buildField("Your Name", name, Icons.person),
                    const SizedBox(height: 12),

                    buildField("Email", email, Icons.email),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: message,
                      maxLines: 5,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Message cannot be empty";
                        }
                        if (value.length < 10) {
                          return "Message must be at least 10 characters";
                        }
                        return null;
                      },

                      decoration: inputDecoration(
                        "Your Message",
                        Icons.message,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ================= BUTTON (IMPROVED) =================
                    Obx(
                      () => SizedBox(
                        width: double.infinity,
                        height: 52,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPink,
                            elevation: 5,
                            shadowColor: primaryPink.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),

                          onPressed: controller.isLoading.value
                              ? null
                              : () async {
                                  if (!_formKey.currentState!.validate())
                                    return;

                                  if (user == null) {
                                    Get.snackbar(
                                      "Login Required",
                                      "Please login first",
                                      backgroundColor: Colors.white,
                                    );
                                    return;
                                  }

                                  await controller.sendMessage(
                                    name: name.text,
                                    email: email.text,
                                    message: message.text,
                                  );

                                  name.clear();
                                  email.clear();
                                  message.clear();
                                },

                          child: controller.isLoading.value
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text(
                                  "Send Message",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // ================= CONTACT INFO CARD =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Column(
                children: [
                  contactRow(Icons.phone, "03XX-XXXXXXX"),
                  const Divider(),
                  contactRow(Icons.email, "support@babyshop.com"),
                  const Divider(),
                  contactRow(Icons.location_on, "Karachi, Pakistan"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================
  Widget buildField(String hint, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "$hint is required";
        }
        return null;
      },

      decoration: inputDecoration(hint, icon),
    );
  }

  // ================= DECORATION =================
  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: primaryPink),
      filled: true,
      fillColor: const Color(0xfff6f7fb),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  // ================= CONTACT ROW =================
  Widget contactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: primaryPink),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}