import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Models/UserModel.dart';
class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});
  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}
class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: primaryPink,
        centerTitle: true,
        title: const Text(
          "Users List",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          // ================= SEARCH BAR =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: TextField(
                controller: searchController,
                onChanged: (v) => setState(() {}),
                decoration: InputDecoration(
                  hintText: "Search users...",
                  prefixIcon: Icon(Icons.search, color: primaryPink),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ================= USERS LIST =================
          Expanded(
            child: StreamBuilder(
              stream: firestore.collection("users").snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                // 🔥 ONLY USERS (ADMIN REMOVE)
                List<UserModel> users = snapshot.data!.docs
                    .map((e) => UserModel.fromMap(e.data()))
                    .where((u) => u.isAdmin == false)
                    .toList();

                // SEARCH FILTER
                String query = searchController.text.toLowerCase();
                if (query.isNotEmpty) {
                  users = users.where((u) {
                    return u.userName.toLowerCase().contains(query) ||
                        u.userEmail.toLowerCase().contains(query);
                  }).toList();
                }

                if (users.isEmpty) {
                  return const Center(child: Text("No Users Found"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return _userCard(users[index], primaryPink, width);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= USER CARD (CLEAN UI) =================
  Widget _userCard(UserModel user, Color primaryPink, double width) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          // AVATAR
          CircleAvatar(
            radius: 26,
            backgroundColor: primaryPink.withOpacity(0.15),
            child: Text(
              user.userName.isNotEmpty
                  ? user.userName[0].toUpperCase()
                  : "?",
              style: TextStyle(
                color: primaryPink,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // USER INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.userName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  user.userEmail,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // DELETE ONLY BUTTON
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              _deleteUser(user.userId);
            },
          ),
        ],
      ),
    );
  }

  // ================= DELETE USER =================
  void _deleteUser(String id) {
    Get.defaultDialog(
      title: "Delete User",
      middleText: "Are you sure you want to delete this user?",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        await firestore.collection("users").doc(id).delete();

        Get.back();
        Get.snackbar(
          "Deleted",
          "User removed successfully",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      },
    );
  }
}