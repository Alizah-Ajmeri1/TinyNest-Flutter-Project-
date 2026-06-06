import 'dart:async';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/CategoryController.dart';
import 'package:miniproject/Controllers/ProductController.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/UserPanel/AboutUsScreen.dart';
import 'package:miniproject/UserPanel/CartScreen.dart';
import 'package:miniproject/UserPanel/ContactUsScreen.dart';
import 'package:miniproject/UserPanel/LoginScreen.dart';
import 'package:miniproject/UserPanel/MyOrderScreen.dart';
import 'package:miniproject/UserPanel/MyProfileScreen.dart';
import 'package:miniproject/UserPanel/ProductDetailScreen.dart';
import 'package:miniproject/UserPanel/ProductScreen.dart';
import 'package:miniproject/UserPanel/SearchScreen.dart';
import 'package:miniproject/UserPanel/WishListSreen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final CategoryController categoryController = Get.put(CategoryController());
  final ProductController productController = Get.put(ProductController());
  final PageController _bannerController = PageController();
  final UIController uiController = Get.isRegistered<UIController>()
      ? Get.find<UIController>()
      : Get.put(UIController());
  final TextEditingController searchController = TextEditingController();
  final user = FirebaseAuth.instance.currentUser;
  int bannerIndex = 0;
  Timer? timer;
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  // 🔥 BANNERS
  List<String> banners = [
    "assets/images/banner1.jpg",
    "assets/images/banner2.jpg",
    "assets/images/banner3.jpg",
    "assets/images/banner4.jpg",
    "assets/images/banner5.jpg",
  ];
  @override
  void initState() {
    super.initState();
    categoryController.FetchCategory();
    productController.FetchProduct();
    startSlider();
  }
  RxString searchText = ''.obs;
  void startSlider() {
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_bannerController.hasClients) {
        bannerIndex++;

        if (bannerIndex >= banners.length) {
          bannerIndex = 0;
        }

        _bannerController.animateToPage(
          bannerIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xfffafafa),

      // ================= DRAWER =================
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              // ================= HEADER =================
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryPink, Colors.pinkAccent],
                  ),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    user?.email?[0].toUpperCase() ?? "G",
                    style: TextStyle(
                      color: primaryPink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                accountName: Text("Welcome User"),
                accountEmail: Text(user?.email ?? ""),
              ),

              // ================= MENU (FIX HERE) =================
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      _drawerItem(Icons.home, "Home", () => Get.back()),
                      _drawerItem(Icons.info, "About Us", () {
                        Get.to(() => AboutUsScreen());
                      }),
                      _drawerItem(Icons.contact_mail, "Contact Us", () {
                        Get.to(() => ContactUsScreen());
                      }),

                      if (user != null)
                        _drawerItem(Icons.shopping_bag, "My Orders", () {
                          Get.to(() => MyOrdersScreen());
                        }),

                      if (user != null)
                        _drawerItem(Icons.favorite, "Wishlist", () {
                          Get.to(() => WishlistScreen());
                        }),

                      if (user != null)
                        _drawerItem(Icons.shopping_cart, "Cart", () {
                          Get.to(() => CartScreen());
                        }),

                      _drawerItem(
                        user == null ? Icons.login : Icons.person,
                        user == null ? "Login" : "My Profile",
                        () {
                          if (user == null) {
                            Get.to(() => LoginScreen());
                          } else {
                            Get.to(() => MyProfileScreen());
                          }
                        },
                      ),

                      if (user != null)
                        _drawerItem(Icons.logout, "Logout", () async {
                          await FirebaseAuth.instance.signOut();
                          Get.offAll(() => LoginScreen());
                        }),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  "TinyNest v1.0",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        shadowColor: const Color.fromARGB(255, 249, 240, 243),

        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: Colors.grey[700]),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", height: 35),

            const SizedBox(width: 8),

            Text(
              "TinyNest",
              style: TextStyle(
                color: primaryPink,
                fontWeight: FontWeight.bold,
                fontFamily: "heading",
                fontSize: 24,
              ),
            ),
          ],
        ),

        centerTitle: true,

        actions: [
          Obx(
            () => Stack(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.grey,
                  ),
                  onPressed: () => Get.to(() => CartScreen()),
                ),
                if (uiController.cartCount.value > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: primaryPink,
                      child: Text(
                        uiController.cartCount.value.toString(),
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // ================= BODY =================
      body: Obx(() {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= SEARCH =================
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),

                child: Container(
                  height: 56,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: GestureDetector(
                    onTap: () {
                      Get.to(SearchScreen());
                    },

                    child: Container(
                      height: 56,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          const SizedBox(width: 15),

                          Icon(Icons.search_rounded, color: primaryPink),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "Search baby products...",

                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 15,
                              ),
                            ),
                          ),

                          Icon(Icons.tune_rounded, color: primaryPink),

                          const SizedBox(width: 15),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // ================= BANNER =================
              SizedBox(
                height: 320,
                width: double.infinity,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _bannerController,
                      itemCount: banners.length,

                      onPageChanged: (index) {
                        setState(() {
                          bannerIndex = index;
                        });
                      },

                      itemBuilder: (_, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ProductScreen(),
                              ),
                            );
                          },

                          child: Image.asset(
                            banners[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        );
                      },
                    ),

                    // DOTS
                    Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(banners.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: bannerIndex == index ? 18 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: bannerIndex == index
                                  ? primaryPink
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ================= BABY SECTION =================
              sectionTitle(
                "Shop by Category",
                const Color.fromARGB(255, 201, 187, 153),
              ),

              const SizedBox(height: 15),

              buildCategoryGrid(
                "baby",
                const Color.fromARGB(255, 201, 187, 153),
              ),

              const SizedBox(height: 25),

              // ================= NEW ARRIVALS =================
              Center(
                child: Column(
                  children: [
                    Text(
                      "New Arrivals",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryPink,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      "Discover what's new!",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              buildProductSlider(),

              const SizedBox(height: 30),

              // ================= KIDS FASHION =================
              sectionTitle("Kid's Fashion", Color.fromARGB(255, 50, 113, 154)),

              const SizedBox(height: 15),

              buildCategoryGrid(
                "kidsFashion",
               Color.fromARGB(255, 50, 113, 154),
              ),

              const SizedBox(height: 25),

              // ================= FOOTWEAR =================
              sectionTitle(
                "Foot Wear",
                const Color.fromARGB(255, 12, 176, 152),
              ),

              const SizedBox(height: 15),
              buildCategoryGrid(
                "footwear",
                const Color.fromARGB(255, 12, 176, 152),
              ),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),

      // ================= BOTTOM NAVIGATION =================
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          type: BottomNavigationBarType.fixed,

          currentIndex: currentIndex,

          selectedItemColor: primaryPink,
          unselectedItemColor: Colors.grey,

          backgroundColor: Colors.white,

          elevation: 10,

          iconSize: 26,

          selectedFontSize: 12,
          unselectedFontSize: 12,

          showSelectedLabels: true,
          showUnselectedLabels: true,

          onTap: (index) async {
            setState(() {
              currentIndex = index;
            });

            if (index == 1) {
              await Get.to(() => WishlistScreen());

              setState(() {
                currentIndex = 0;
              });
            }

            if (index == 2) {
              await Get.to(() => CartScreen());

              setState(() {
                currentIndex = 0;
              });
            }

            if (index == 3) {
              final user = FirebaseAuth.instance.currentUser;

              if (user != null) {
                // 🔥 LOGGED IN → PROFILE SCREEN
                final userData = {
                  "userId": user.uid,
                  "userName": user.email?.split("@")[0] ?? "User",
                  "email": user.email ?? "",
                  "phone": "",
                  "address": "",
                };

                await Get.to(() => MyProfileScreen());
              } else {
                // 🔥 NOT LOGGED IN → LOGIN SCREEN
                await Get.to(() => LoginScreen());
              }

              setState(() {
                currentIndex = 0;
              });
            }
          },

          items: [
            // ================= HOME =================
            const BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(Icons.grid_view_rounded),
              ),
              label: "Shop",
            ),

            // ================= WISHLIST =================
            BottomNavigationBarItem(
              label: "Wishlist",

              icon: Stack(
                clipBehavior: Clip.none,

                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(Icons.favorite_border),
                  ),

                  if (uiController.wishlistCount.value > 0)
                    Positioned(
                      right: -8,
                      top: -2,

                      child: Container(
                        padding: const EdgeInsets.all(4),

                        decoration: BoxDecoration(
                          color: primaryPink,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),

                        child: Text(
                          uiController.wishlistCount.value.toString(),

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ================= CART =================
            BottomNavigationBarItem(
              label: "Cart",

              icon: Stack(
                clipBehavior: Clip.none,

                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(Icons.shopping_cart_outlined),
                  ),

                  if (uiController.cartCount.value > 0)
                    Positioned(
                      right: -8,
                      top: -2,

                      child: Container(
                        padding: const EdgeInsets.all(4),

                        decoration: BoxDecoration(
                          color: primaryPink,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),

                        child: Text(
                          uiController.cartCount.value.toString(),

                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ================= ACCOUNT =================
            const BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(Icons.person_outline),
              ),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget sectionTitle(String title, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  // ================= SIMPLE GRID =================

  Widget buildCategoryGrid(String section, Color labelColor) {
    var categories = categoryController.CategoryList.where(
      (c) => c.section == section,
    ).toList();

    if (categories.isEmpty) {
      return const Center(child: Text("No Categories"));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (_, index) {
          var cat = categories[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductScreen(
                    categoryId: cat.catgId,
                    categoryName: cat.catgName,
                  ),
                ),
              );
            },

            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.white,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: Image.memory(
                        base64Decode(cat.catgImage),
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10),

                    decoration: BoxDecoration(
                      color: labelColor, // 🔥 ONLY COLOR CHANGES
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(18),
                      ),
                    ),

                    child: Text(
                      cat.catgName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  // ================= PRODUCT SLIDER =================

  Widget buildProductSlider() {
    if (productController.productList.isEmpty) {
      return const Center(child: Text("No Products"));
    }

    return SizedBox(
      height: 310,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: productController.productList.length,

        itemBuilder: (_, index) {
          var product = productController.productList[index];

          double price = double.tryParse(product.prodPrice.toString()) ?? 0;

          double discount = double.tryParse(product.discount.toString()) ?? 0;

          bool hasDiscount = discount > 0;

          double finalPrice = hasDiscount
              ? price - (price * discount / 100)
              : price;

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(
                    product: product,
                    categoryName:
                        productController.categoryMap[product.categoryId] ??
                        "Category",
                  ),
                ),
              );
            },

            child: Container(
              width: 185,

              margin: const EdgeInsets.only(left: 12, right: 4, bottom: 8),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // ================= IMAGE =================
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),

                        child: Image.memory(
                          base64Decode(product.prodImage),

                          height: 165,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      // DISCOUNT BADGE
                      if (hasDiscount)
                        Positioned(
                          top: 10,
                          left: 10,

                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Text(
                              "-${discount.toStringAsFixed(0)}%",

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  // ================= DETAILS =================
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          // PRODUCT NAME
                          Text(
                            product.prodName,

                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 3),

                          // CATEGORY
                          Text(
                            productController.categoryMap[product.categoryId] ??
                                "",

                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 11,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // PRICE ROW
                          Row(
                            children: [
                              // FINAL PRICE
                              Text(
                                "Rs ${(product.finalPrice ?? product.prodPrice).toStringAsFixed(0)}",

                                style: TextStyle(
                                  color: primaryPink,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(width: 6),

                              // OLD PRICE
                              if (hasDiscount)
                                Text(
                                  "Rs ${product.prodPrice.toStringAsFixed(0)}",

                                  style: const TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                            ],
                          ),

                          const Spacer(),

                          // BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 38,

                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryPink,

                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),

                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductDetailScreen(
                                      product: product,

                                      categoryName:
                                          productController.categoryMap[product
                                              .categoryId] ??
                                          "Category",
                                    ),
                                  ),
                                );
                              },

                              child: const Text(
                                "Quick Shop",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: primaryPink),
      title: Text(title),
      onTap: onTap,
    );
  }
}
