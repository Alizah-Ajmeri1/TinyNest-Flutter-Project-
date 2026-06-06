import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});
  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}
class _MyProfileScreenState extends State<MyProfileScreen> {
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadUser();
  }
  Future<void> loadUser() async {
    final user = auth.currentUser;
    if (user == null) return;
    final doc = await firestore.collection("users").doc(user.uid).get();
    final data = doc.data();
    setState(() {
      nameController.text = data?["userName"] ?? "";
      emailController.text = data?["userEmail"] ?? user.email ?? "";
      isLoading = false;
    });
  }
  Future<void> updateProfile() async {
    final user = auth.currentUser;
    if (user == null) return;
    await firestore.collection("users").doc(user.uid).update({
      "userName": nameController.text.trim(),
      "userEmail": emailController.text.trim(),
    });

    Get.snackbar(
      "Success",
      "Profile updated",
      backgroundColor: primaryPink,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryPink),
        title: Text(
          "My Profile",
          style: TextStyle(color: primaryPink, fontWeight: FontWeight.bold),
        ),
      ),

      // ================= BODY =================
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ================= AVATAR =================
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: primaryPink.withOpacity(0.2),
                    child: Text(
                      nameController.text.isNotEmpty
                          ? nameController.text[0].toUpperCase()
                          : "U",
                      style: TextStyle(
                        fontSize: 28,
                        color: primaryPink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= NAME =================
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      prefixIcon: Icon(Icons.person, color: primaryPink),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ================= EMAIL (READ ONLY RECOMMENDED) =================
                  TextField(
                    controller: emailController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Email (cannot change)",
                      prefixIcon: Icon(Icons.email, color: primaryPink),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= SAVE BUTTON =================
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: updateProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryPink,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Save Changes",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}