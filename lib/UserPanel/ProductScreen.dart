import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/CartController.dart';
import 'package:miniproject/Controllers/ProductController.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/UserPanel/CartScreen.dart';
import 'package:miniproject/UserPanel/LoginScreen.dart';
import 'package:miniproject/UserPanel/ProductDetailScreen.dart';
class ProductScreen extends StatefulWidget {
  final String? categoryId;
  final String? categoryName;
  const ProductScreen({super.key, this.categoryId, this.categoryName});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}
class _ProductScreenState extends State<ProductScreen> {
  int quantity = 1;
  final ProductController controller = Get.put(ProductController());
  final CartController cartController = Get.put(CartController());
  final FirebaseAuth auth = FirebaseAuth.instance;
  final TextEditingController searchController = TextEditingController();
  final UIController uiController = Get.find<UIController>();
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  // ================= CHECK LOGIN =================
  bool isUserLoggedIn() {
    return auth.currentUser != null;
  }
  // ================= LOGIN REDIRECT =================
  bool requireLogin() {
    if (!isUserLoggedIn()) {
      Get.snackbar("Login Required", "Please login first");
      Get.to(() => LoginScreen());
      return false;
    }
    return true;
  }

  bool isGrid = true;
  RxString searchText = ''.obs;

  @override
  void initState() {
    super.initState();
    controller.FetchProduct();
    controller.FetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,

        iconTheme: IconThemeData(color: primaryPink),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.categoryName ?? "Products",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: primaryPink,
                fontWeight: FontWeight.bold,
                fontSize: width * 0.052,
              ),
            ),

            Text(
              "Premium baby products",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: width * 0.030,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
            icon: Icon(
              isGrid ? Icons.view_agenda : Icons.grid_view_rounded,
              color: primaryPink,
            ),
          ),

          // ================= WISHLIST BADGE FIX =================
          Obx(
            () => Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_border_rounded, color: primaryPink),
                ),

                if (uiController.wishlistCount.value > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        uiController.wishlistCount.value.toString(),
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

          // ================= CART BADGE FIX =================
          Obx(
            () => Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {
                    Get.to(() => CartScreen());
                  },
                  icon: Icon(Icons.shopping_cart_outlined, color: primaryPink),
                ),

                if (cartController.cartCount.value > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cartController.cartCount.value.toString(),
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
        ],
      ),

      // ================= BODY =================
      body: Obx(() {
        var products = controller.productList;

        // CATEGORY FILTER

        if (widget.categoryId != null) {
          products = products
              .where((p) => p.categoryId == widget.categoryId)
              .toList()
              .obs;
        }

        // SEARCH FILTER

        products = products
            .where(
              (p) => p.prodName.toString().toLowerCase().contains(
                searchText.value.toLowerCase(),
              ),
            )
            .toList()
            .obs;

        return CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          physics: const BouncingScrollPhysics(),

          slivers: [
            // ================= SEARCH =================
            SliverToBoxAdapter(
              child: Padding(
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

                  child: TextField(
                    controller: searchController,

                    onChanged: (value) {
                      searchText.value = value;
                    },

                    decoration: InputDecoration(
                      border: InputBorder.none,

                      hintText: "Search baby products...",

                      hintStyle: TextStyle(color: Colors.grey.shade500),

                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: primaryPink,
                      ),

                      suffixIcon: Icon(Icons.tune_rounded, color: primaryPink),

                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ),
            ),

            // ================= BANNER =================
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),

                height: width > 700 ? 280 : 200,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),

                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [primaryPink, const Color(0xffffa6bf)],
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: primaryPink.withOpacity(0.28),
                      blurRadius: 14,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final bannerWidth = constraints.maxWidth;

                    final bool isLargeScreen = bannerWidth > 700;

                    return Stack(
                      children: [
                        Positioned(
                          top: -30,
                          right: -30,

                          child: Container(
                            height: isLargeScreen ? 180 : 120,
                            width: isLargeScreen ? 180 : 120,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.10),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: -40,
                          right: 40,

                          child: Container(
                            height: isLargeScreen ? 140 : 100,
                            width: isLargeScreen ? 140 : 100,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isLargeScreen ? 40 : 20,
                            vertical: isLargeScreen ? 30 : 20,
                          ),

                          child: Row(
                            children: [
                              // ================= TEXT =================
                              Expanded(
                                flex: 5,

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  mainAxisAlignment: MainAxisAlignment.center,

                                  children: [
                                    Text(
                                      "Baby Care Collection",

                                      maxLines: 2,

                                      overflow: TextOverflow.ellipsis,

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,

                                        fontSize: isLargeScreen
                                            ? 34
                                            : bannerWidth * 0.065,

                                        height: 1.2,
                                      ),
                                    ),

                                    SizedBox(height: isLargeScreen ? 16 : 10),

                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth: isLargeScreen ? 450 : 260,
                                      ),

                                      child: Text(
                                        "Soft, premium & safe essentials specially designed for your little one.",

                                        maxLines: 3,

                                        overflow: TextOverflow.ellipsis,

                                        style: TextStyle(
                                          color: Colors.white,

                                          fontSize: isLargeScreen
                                              ? 16
                                              : bannerWidth * 0.032,

                                          height: 1.5,
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: isLargeScreen ? 24 : 18),

                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: isLargeScreen ? 28 : 20,
                                        vertical: isLargeScreen ? 14 : 10,
                                      ),

                                      decoration: BoxDecoration(
                                        color: Colors.white,

                                        borderRadius: BorderRadius.circular(16),
                                      ),

                                      child: Text(
                                        "Shop Now",

                                        style: TextStyle(
                                          color: primaryPink,
                                          fontWeight: FontWeight.bold,

                                          fontSize: isLargeScreen ? 16 : 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(width: isLargeScreen ? 40 : 12),

                              // ================= IMAGE / ICON =================
                              Expanded(
                                flex: 2,

                                child: Center(
                                  child: Container(
                                    height: isLargeScreen ? 170 : 90,

                                    width: isLargeScreen ? 170 : 90,

                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,

                                      color: Colors.white.withOpacity(0.15),
                                    ),

                                    child: Icon(
                                      Icons.child_care_rounded,

                                      color: Colors.white,

                                      size: isLargeScreen ? 90 : 45,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 22)),

            // ================= EMPTY =================
            if (products.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,

                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: width * 0.22,
                        color: Colors.grey.shade400,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "No Products Found",

                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: width * 0.042,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            // ================= GRID =================
            else if (isGrid)
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    var product = products[index];

                    return productCard(product, width);
                  }, childCount: products.length),

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: width < 600 ? 2 : 3,

                    crossAxisSpacing: 14,
                    mainAxisSpacing: 16,

                    // IMPORTANT FIX
                    mainAxisExtent: width < 400 ? 320 : 350,
                  ),
                ),
              )
            // ================= LIST =================
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    var product = products[index];

                    return productTile(product, width);
                  }, childCount: products.length),
                ),
              ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        );
      }),
    );
  }

  // ================= PRODUCT CARD =================

  Widget productCard(product, double width) {
    double price = double.tryParse(product.prodPrice.toString()) ?? 0;
    double discount = double.tryParse(product.discount.toString()) ?? 0;

    bool hasDiscount = discount > 0;
    double finalPrice = hasDiscount ? price - (price * discount / 100) : price;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: product,
              categoryName:
                  controller.categoryMap[product.categoryId] ?? "Category",
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= IMAGE =================
            Expanded(
              flex: 6,
              child: Stack(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(
                            product: product,
                            categoryName:
                                controller.categoryMap[product.categoryId] ??
                                "Category",
                          ),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      child: Image.memory(
                        base64Decode(product.prodImage),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  //  WISHLIST
                  // ================= WISHLIST =================
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Obx(() {
                      bool liked = controller.isWishlisted(product);

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                            ),
                          ],
                        ),

                        child: IconButton(
                          icon: Icon(
                            liked ? Icons.favorite : Icons.favorite_border,
                            color: Colors.red,
                          ),

                          onPressed: () {
                            if (!requireLogin()) return;

                            controller.toggleWishlist(product);

                            Get.snackbar(
                              controller.isWishlisted(product)
                                  ? "Added ❤️"
                                  : "Removed ❤️",
                              controller.isWishlisted(product)
                                  ? "Added to wishlist"
                                  : "Removed from wishlist",
                            );
                          },
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // ================= DETAILS =================
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.categoryMap[product.categoryId] ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: primaryPink,
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.03,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      product.prodName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.039,
                      ),
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        if (hasDiscount)
                          Text(
                            "Rs ${price.toStringAsFixed(0)}",
                            style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey.shade500,
                              fontSize: width * 0.028,
                            ),
                          ),

                        const SizedBox(width: 6),

                        Text(
                          "Rs ${finalPrice.toStringAsFixed(0)}",
                          style: TextStyle(
                            color: primaryPink,
                            fontWeight: FontWeight.bold,
                            fontSize: width * 0.04,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        onPressed: () async {
                          if (!requireLogin()) return;

                          int stock =
                              int.tryParse(product.stock.toString()) ?? 0;

                          if (stock <= 0 || product.isAvailable == false) {
                            Get.snackbar(
                              "Out Of Stock",
                              "${product.prodName} is unavailable",
                              backgroundColor: Colors.white,
                            );

                            return;
                          }

                          double price =
                              double.tryParse(
                                product.prodPrice?.toString() ?? "0",
                              ) ??
                              0;

                          double discount =
                              double.tryParse(
                                product.discount?.toString() ?? "0",
                              ) ??
                              0;

                          double finalPrice = discount > 0
                              ? price - (price * discount / 100)
                              : price;

                          // ================= CHECK ALREADY ADDED =================
                          if (uiController.isInCart(product.prodId)) {
                            Get.snackbar(
                              "Already Added 🛒",
                              "Product already in cart",
                            );
                            return;
                          }

                          await cartController.addToCart(
                            productId: product.prodId.toString(),
                            name: product.prodName.toString(),
                            image: product.prodImage.toString(),
                            price: finalPrice,
                            quantity: quantity,
                            deliveryCharges:
                                double.tryParse(
                                  product.deliveryCharges.toString(),
                                ) ??
                                0,
                          );

                          uiController.addToCart(product.prodId);

                          Get.snackbar("Added 🛒", "Product added to cart");
                        },
                        child: const Text(
                          "Add To Cart",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold, fontSize:10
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
  }
  // ================= LIST TILE =================

  Widget productTile(product, double width) {
    double price = double.tryParse(product.prodPrice.toString()) ?? 0;

    double discount = double.tryParse(product.discount.toString()) ?? 0;

    bool hasDiscount = discount > 0;

    double finalPrice = hasDiscount ? price - (price * discount / 100) : price;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: IntrinsicHeight(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                bottomLeft: Radius.circular(22),
              ),

              child: Image.memory(
                base64Decode(product.prodImage),

                width: width * 0.30,

                fit: BoxFit.cover,
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      controller.categoryMap[product.categoryId] ?? "",

                      style: TextStyle(
                        color: primaryPink,
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.03,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      product.prodName,

                      maxLines: 2,

                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.040,
                        height: 1.3,
                      ),
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.prodName,

                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,

                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Flexible(
                          child: Text(
                            "Rs ${product.prodPrice}",

                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              color: primaryPink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,

                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryPink,

                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),

                              onPressed: () async {
                                if (!requireLogin()) return;

                                int stock =
                                    int.tryParse(product.stock.toString()) ?? 0;

                                if (stock <= 0 ||
                                    product.isAvailable == false) {
                                  Get.snackbar(
                                    "Out Of Stock",
                                    "${product.prodName} is unavailable",
                                    backgroundColor: Colors.white,
                                  );

                                  return;
                                }

                                double price =
                                    double.tryParse(
                                      product.prodPrice?.toString() ?? "0",
                                    ) ??
                                    0;

                                double discount =
                                    double.tryParse(
                                      product.discount?.toString() ?? "0",
                                    ) ??
                                    0;

                                double finalPrice = discount > 0
                                    ? price - (price * discount / 100)
                                    : price;

                                // ================= ALREADY ADDED =================

                                if (uiController.isInCart(product.prodId)) {
                                  Get.snackbar(
                                    "Already Added 🛒",
                                    "Product already in cart",
                                  );
                                  return;
                                }

                                await cartController.addToCart(
                                  productId: product.prodId.toString(),
                                  name: product.prodName.toString(),
                                  image: product.prodImage.toString(),
                                  price: finalPrice,
                                  quantity: quantity,
                                  deliveryCharges:
                                      double.tryParse(
                                        product.deliveryCharges.toString(),
                                      ) ??
                                      0,
                                );

                                uiController.addToCart(product.prodId);

                                Get.snackbar(
                                  "Added 🛒",
                                  "Product added to cart",
                                );
                              },
                              child: FittedBox(
                                child: Text(
                                  "Add To Cart",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.033,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: Obx(() {
                            bool liked = controller.isWishlisted(product);

                            return IconButton(
                              onPressed: () {
                                if (!requireLogin()) return;

                                controller.toggleWishlist(product);

                                if (uiController.isInWishlist(product.prodId)) {
                                  uiController.removeFromWishlist(
                                    product.prodId,
                                  );

                                  Get.snackbar(
                                    "Removed ❤️",
                                    "Removed from wishlist",
                                  );
                                } else {
                                  uiController.addToWishlist(product.prodId);

                                  Get.snackbar("Added ❤️", "Added to wishlist");
                                }
                              },

                              icon: Icon(
                                liked ? Icons.favorite : Icons.favorite_border,
                                color: Colors.red,
                                size: width * 0.055,
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
