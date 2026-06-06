import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/AdminPanel/AddCatg.dart';
import 'package:miniproject/AdminPanel/AddProduct.dart';
import 'package:miniproject/AdminPanel/AdminOrderListScreen.dart';
import 'package:miniproject/AdminPanel/CategoryList.dart';
import 'package:miniproject/AdminPanel/ContactScreen.dart';
import 'package:miniproject/AdminPanel/ProductList.dart';
import 'package:miniproject/AdminPanel/adminUsersScreen.dart';
import 'package:miniproject/Controllers/CategoryController.dart';
import 'package:miniproject/Controllers/ProductController.dart';
import 'package:miniproject/Controllers/OrderController.dart';
import 'package:miniproject/UserPanel/HomeScreen.dart';
class AdminHome extends StatefulWidget {
  const AdminHome({super.key});
  @override
  State<AdminHome> createState() => _AdminHomeState();
}
class _AdminHomeState extends State<AdminHome> {
  int currentIndex = 0;
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  final CategoryController categoryController = Get.put(CategoryController());
  final ProductController productController = Get.put(ProductController());
  final OrderController orderController = Get.put(OrderController());
  @override
  void initState() {
    super.initState();
    categoryController.FetchCategory();
    productController.FetchProduct();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      // ================= APPBAR =================

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu_rounded, color: primaryPink, size: 26),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/images/logo.png", height: 28),

              const SizedBox(width: 6),

              Text(
                "TinyNest Admin",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: primaryPink,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ],
          ),
        ),

        actions: const [SizedBox(width: 48)],
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        width: 290,
        backgroundColor: Colors.white,

        child: SafeArea(
          child: Column(
            children: [
              // ================= HEADER =================
              Container(
                margin: const EdgeInsets.all(14),

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryPink, Colors.pinkAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color: primaryPink.withOpacity(0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Icon(
                        Icons.admin_panel_settings,
                        color: primaryPink,
                        size: 32,
                      ),
                    ),

                    const SizedBox(width: 14),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "TinyNest",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "Admin Dashboard",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ================= MENU =================
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),

                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 10,
                    top: 6,
                    bottom: 20,
                  ),

                  child: Column(
                    children: [
                      adminDrawerItem(Icons.dashboard_rounded, "Dashboard", 0),

                      adminDrawerItem(Icons.category_rounded, "Categories", 1),

                      adminDrawerItem(
                        Icons.shopping_bag_rounded,
                        "Products",
                        2,
                      ),

                      adminDrawerItem(Icons.people_alt_rounded, "Users", 3),

                      adminDrawerItem(Icons.receipt_long_rounded, "Orders", 4),

                      adminDrawerItem(
                        Icons.contact_support_rounded,
                        "Contact",
                        5,
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: const Text("Logout"),
                        onTap: () {
                          Get.back(); // close drawer
                          Get.to(HomeScreen()); 
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // ================= FOOTER =================
              Padding(
                padding: const EdgeInsets.only(bottom: 16),

                child: Text(
                  "TinyNest Admin v1.0",
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),

      // ================= BODY =================
      body: getScreen(),

      // ================= FLOAT BUTTON =================
      floatingActionButton: currentIndex == 1 || currentIndex == 2
          ? FloatingActionButton(
              backgroundColor: primaryPink,

              elevation: 6,

              child: const Icon(Icons.add, color: Colors.white),

              onPressed: () {
                if (currentIndex == 1) {
                  Get.to(() => AddCategory());
                }

                if (currentIndex == 2) {
                  Get.to(() => AddProduct());
                }
              },
            )
          : null,

      // ================= BOTTOM BAR =================
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(14, 0, 14, 14),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 18,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),

          child: BottomNavigationBar(
            currentIndex: currentIndex > 3 ? 0 : currentIndex,

            type: BottomNavigationBarType.fixed,

            backgroundColor: Colors.white,

            elevation: 0,

            selectedItemColor: primaryPink,

            unselectedItemColor: Colors.grey,

            selectedFontSize: 12,
            unselectedFontSize: 11,

            iconSize: 26,

            onTap: (index) async {
              // HOME
              if (index == 0) {
                setState(() {
                  currentIndex = 0;
                });
              }

              // USERS
              if (index == 1) {
                await Get.to(() => AdminUsersScreen());
              }

              // ORDERS
              if (index == 2) {
                await Get.to(() => const AdminOrderListScreen());
              }

              // CONTACT
              if (index == 3) {
                await Get.to(() => AdminContactScreen());
              }
            },

            items: const [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.home_rounded),
                ),
                label: "Home",
              ),

              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.people_alt_rounded),
                ),
                label: "Users",
              ),

              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.receipt_long_rounded),
                ),
                label: "Orders",
              ),

              BottomNavigationBarItem(
                icon: Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Icon(Icons.contact_support_rounded),
                ),
                label: "Contact",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SCREEN SWITCH =================

  Widget getScreen() {
    switch (currentIndex) {
      case 0:
        return dashboardUI();

      case 1:
        return CategoryListScreen();

      case 2:
        return ProductListScreen();

      case 3:
        return AdminUsersScreen();

      case 4:
        return const AdminOrderListScreen();

      default:
        return dashboardUI();
    }
  }

  // ================= DASHBOARD =================

  Widget dashboardUI() {
    return StreamBuilder<Map<String, int>>(
      stream: orderController.getOrderStats(),

      builder: (context, snapshot) {
        final data = snapshot.data ?? {};

        int pending = data["pending"] ?? 0;

        int delivered = data["delivered"] ?? 0;

        int cancelled = data["cancelled"] ?? 0;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ================= WELCOME =================
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryPink, Colors.pinkAccent],
                  ),

                  borderRadius: BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color: primaryPink.withOpacity(0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),

                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: const Icon(
                        Icons.storefront_rounded,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),

                    const SizedBox(width: 16),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Welcome Back 👋",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Manage your store professionally",

                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ================= STATS =================
              Row(
                children: [
                  Expanded(
                    child: statCard(
                      "Pending",
                      "$pending",
                      Colors.orange,
                      Icons.pending_actions,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: statCard(
                      "Delivered",
                      "$delivered",
                      Colors.green,
                      Icons.local_shipping,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: statCard(
                      "Cancelled",
                      "$cancelled",
                      Colors.red,
                      Icons.cancel,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: statCard(
                      "Total",
                      "${pending + delivered + cancelled}",
                      primaryPink,
                      Icons.shopping_bag,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ================= CHART =================
              Container(
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(26),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),

                      blurRadius: 12,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: primaryPink.withOpacity(0.12),

                          child: Icon(
                            Icons.bar_chart_rounded,
                            color: primaryPink,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          "Weekly Orders",

                          style: TextStyle(
                            color: primaryPink,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 180,

                      child: BarChart(
                        BarChartData(
                          gridData: FlGridData(show: false),

                          titlesData: FlTitlesData(show: false),

                          borderData: FlBorderData(show: false),

                          barGroups: List.generate(
                            7,
                            (i) => BarChartGroupData(
                              x: i,

                              barRods: [
                                BarChartRodData(
                                  toY: (i + 3).toDouble(),

                                  width: 14,

                                  color: primaryPink,

                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ================= RECENT =================
              Text(
                "Recent Activity",

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryPink,
                ),
              ),

              const SizedBox(height: 14),

              recentTile(
                Icons.shopping_cart,
                "New order received",
                "2 mins ago",
              ),

              recentTile(Icons.category, "Category updated", "1 hour ago"),

              recentTile(Icons.inventory_2, "Product added", "Today"),
            ],
          ),
        );
      },
    );
  }

  // ================= STAT CARD =================

  Widget statCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          CircleAvatar(
            radius: 20,

            backgroundColor: color.withOpacity(0.12),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 16),

          Text(
            value,

            style: TextStyle(
              color: color,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,

            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ================= RECENT TILE =================

  Widget recentTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 24,

            backgroundColor: primaryPink.withOpacity(0.12),

            child: Icon(icon, color: primaryPink),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= DRAWER ITEM =================

  Widget adminDrawerItem(IconData icon, String title, int index) {
    bool active = currentIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

        tileColor: active ? primaryPink.withOpacity(0.12) : Colors.transparent,

        leading: Icon(icon, color: active ? primaryPink : Colors.grey.shade700),

        title: Text(
          title,

          style: TextStyle(
            color: active ? primaryPink : Colors.black87,

            fontWeight: active ? FontWeight.bold : FontWeight.w500,
          ),
        ),

        trailing: active
            ? Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: primaryPink,
              )
            : null,

        onTap: () async {
          Navigator.pop(context);

          // DASHBOARD
          if (index == 0) {
            setState(() {
              currentIndex = 0;
            });
          }
          // CATEGORIES
          else if (index == 1) {
            setState(() {
              currentIndex = 1;
            });
          }
          // PRODUCTS
          else if (index == 2) {
            setState(() {
              currentIndex = 2;
            });
          }
          // USERS
          else if (index == 3) {
            await Get.to(() => AdminUsersScreen());
          }
          // ORDERS
          else if (index == 4) {
            await Get.to(() => const AdminOrderListScreen());
          }
          // CONTACT
          else if (index == 5) {
            await Get.to(() => AdminContactScreen());
          }
        },
      ),
    );
  }
}
