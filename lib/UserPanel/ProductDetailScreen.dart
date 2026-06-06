import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/CartController.dart';
import 'package:miniproject/Controllers/ProductController.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/Models/ReviewModel.dart';
import 'package:miniproject/UserPanel/CartScreen.dart';
import 'package:miniproject/UserPanel/LoginScreen.dart';
class ProductDetailScreen extends StatefulWidget {
  final dynamic product;
  final String categoryName;
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.categoryName,
  });
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}
class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  final ProductController controller = Get.put(ProductController());
  final CartController cartController = Get.put(CartController());
  final UIController uiController = Get.find<UIController>();
  final FirebaseAuth auth = FirebaseAuth.instance;
  // ================= CHECK LOGIN =================
  bool isUserLoggedIn() {
    return auth.currentUser != null;
  }
  // ================= LOGIN REDIRECT =================
  bool checkLoginAndRedirect() {
    if (!isUserLoggedIn()) {
      Get.snackbar(
        "Login Required",
        "Please login first",
        backgroundColor: Colors.white,
      );

      Get.to(() => LoginScreen());

      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    // ================= PRICE =================

    double price = double.tryParse(product.prodPrice?.toString() ?? "0") ?? 0;

    double discount = double.tryParse(product.discount?.toString() ?? "0") ?? 0;

    bool hasDiscount = discount > 0;

    double finalPrice = hasDiscount ? price - (price * discount / 100) : price;

    // ================= DELIVERY =================

    double deliveryCharges = finalPrice > 3000
        ? 0
        : double.tryParse(product.deliveryCharges?.toString() ?? "250") ?? 250;

    // ================= TOTAL =================

    double totalPrice = (finalPrice * quantity) + deliveryCharges;

    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),

        title: const Text(
          "Product Details",

          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        actions: [
          Obx(() {
            bool liked = controller.isWishlisted(product);

            return IconButton(
              icon: Icon(
                liked ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () {
                if (!checkLoginAndRedirect()) return;

                controller.toggleWishlist(product);
                Get.snackbar(
                  controller.isWishlisted(product) ? "Added ❤️" : "Removed ❤️",
                  controller.isWishlisted(product)
                      ? "Added to wishlist"
                      : "Removed from wishlist",
                );
              },
            );
          }),
        ],
      ),

      // ================= BOTTOM BAR =================
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

        decoration: BoxDecoration(
          color: Colors.white,

          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10),
          ],
        ),

        child: Row(
          children: [
            // ================= ADD TO CART =================
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: primaryPink),

                  padding: const EdgeInsets.symmetric(vertical: 14),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                onPressed: () async {
                  if (!checkLoginAndRedirect()) return;

                  // ================= CHECK ALREADY IN CART =================

                  bool alreadyInCart = uiController.isInCart(
                    product.prodId.toString(),
                  );

                  if (alreadyInCart) {
                    Get.snackbar(
                      "Already Added 🛒",
                      "Product already exists in cart",
                      backgroundColor: Colors.white,
                    );

                    return;
                  }

                  // ================= STOCK CHECK =================

                  int stock = int.tryParse(product.stock.toString()) ?? 0;

                  if (stock <= 0 || product.isAvailable == false) {
                    Get.snackbar(
                      "Out Of Stock",
                      "${product.prodName} is unavailable",
                    );

                    return;
                  }

                  // ================= PRICE =================

                  double price =
                      double.tryParse(product.prodPrice?.toString() ?? "0") ??
                      0;

                  double discount =
                      double.tryParse(product.discount?.toString() ?? "0") ?? 0;

                  double finalPrice = discount > 0
                      ? price - (price * discount / 100)
                      : price;

                  // ================= PRODUCT ID CHECK =================

                  if (product.prodId == null ||
                      product.prodId.toString().isEmpty) {
                    Get.snackbar("Error", "Product ID missing");

                    return;
                  }

                  // ================= ADD TO CART =================

                  await cartController.addToCart(
                    productId: product.prodId.toString(),
                    name: product.prodName.toString(),
                    image: product.prodImage.toString(),
                    price: finalPrice,
                    quantity: quantity,

                    deliveryCharges:
                        double.tryParse(product.deliveryCharges.toString()) ??
                        0,
                  );

                  // ================= UPDATE UI CONTROLLER =================

                  uiController.addToCart(product.prodId.toString());

                  // ================= SUCCESS =================

                  Get.snackbar(
                    "Added To Cart 🛒",
                    "${product.prodName} added successfully",
                    backgroundColor: Colors.white,
                  );

                  Get.to(() => CartScreen());
                },

                child: Text(
                  "Add To Cart",

                  style: TextStyle(
                    color: primaryPink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // ================= WHISHLIST =================
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPink,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (!checkLoginAndRedirect()) return;
                  bool alreadyAdded = uiController.isInWishlist(
                    product.prodId.toString(),
                  );
                  if (alreadyAdded) {
                    Get.snackbar(
                      "Already Added",
                      "Product already exists in wishlist",
                      backgroundColor: Colors.white,
                    );
                    return;
                  }
                  uiController.addToWishlist(product.prodId.toString());
                  Get.snackbar(
                    "Wishlist ❤️",
                    "Product added to wishlist",
                    backgroundColor: Colors.white,
                  );
                },
                child: Text(
                  "Add to WishList",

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

      // ================= BODY =================
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= IMAGE =================
            Container(
              color: Colors.white,

              child: Stack(
                children: [
                  Hero(
                    tag: product.prodId,

                    child: Image.memory(
                      base64Decode(product.prodImage),

                      height: 360,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  // ================= DISCOUNT =================
                  if (hasDiscount)
                    Positioned(
                      top: 16,
                      left: 16,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.red,

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          "-${discount.toStringAsFixed(0)}% OFF",

                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  // ================= FEATURED =================
                  if (product.isFeatured == true)
                    Positioned(
                      top: 16,
                      right: 16,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.orange,

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: const Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.white),

                            SizedBox(width: 5),

                            Text(
                              "Featured",

                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // ================= DETAILS =================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // ================= CATEGORY =================
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),

                    decoration: BoxDecoration(
                      color: primaryPink.withOpacity(0.1),

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Text(
                      widget.categoryName,

                      style: TextStyle(
                        color: primaryPink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ================= PRODUCT NAME =================
                  Text(
                    product.prodName ?? "",

                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ================= BRAND =================
                  if (product.brand != null &&
                      product.brand.toString().isNotEmpty)
                    Text(
                      "Brand: ${product.brand}",

                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                  const SizedBox(height: 12),

                  // ================= RATING =================
                  Row(
                    children: [
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            Icons.star,

                            size: 18,

                            color: index < ((product.rating ?? 0).round())
                                ? Colors.amber
                                : Colors.grey.shade300,
                          );
                        }),
                      ),

                      const SizedBox(width: 8),

                      Text(
                        "${product.rating ?? 0} (${product.reviewCount ?? 0} Reviews)",

                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // ================= PRICE =================
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [
                      Text(
                        "Rs ${(finalPrice * quantity).toStringAsFixed(0)}",

                        style: TextStyle(
                          color: primaryPink,
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),

                      const SizedBox(width: 10),

                      if (hasDiscount)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5),

                          child: Text(
                            "Rs ${price.toStringAsFixed(0)}",

                            style: const TextStyle(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // ================= STOCK =================
                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),

                          blurRadius: 5,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        detailRow(
                          "Availability",

                          (product.stock ?? 0) > 0
                              ? "In Stock"
                              : "Out of Stock",

                          color: (product.stock ?? 0) > 0
                              ? Colors.green
                              : Colors.red,
                        ),

                        detailRow("Stock Left", "${product.stock ?? 0}"),

                        detailRow(
                          "Delivery Type",
                          product.deliveryType ?? "Standard Delivery",
                        ),

                        detailRow(
                          "Delivery Charges",

                          deliveryCharges == 0
                              ? "Free"
                              : "Rs ${deliveryCharges.toStringAsFixed(0)}",
                        ),

                        detailRow(
                          "Estimated Delivery",
                          "${product.deliveryDays ?? "3-5"} Days",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= DESCRIPTION =================
                  const Text(
                    "Description",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.prodDescription ?? "No description available",

                    style: TextStyle(color: Colors.grey.shade700, height: 1.7),
                  ),

                  const SizedBox(height: 25),

                  // ================= PRODUCT DETAILS =================
                  const Text(
                    "Product Details",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                  ),

                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),

                          blurRadius: 5,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        detailRow("Material", product.material ?? "N/A"),

                        detailRow("Age Group", product.ageGroup ?? "N/A"),

                        detailRow("Washable", product.washable ?? "N/A"),

                        detailRow(
                          "Skin Friendly",
                          product.skinFriendly ?? "N/A",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ================= QUANTITY =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Quantity",

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (quantity > 1) {
                                  setState(() {
                                    quantity--;
                                  });
                                }
                              },

                              icon: const Icon(Icons.remove),
                            ),

                            Text(
                              quantity.toString(),

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  quantity++;
                                });
                              },

                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ================= FEATURES =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    children: [
                      featureBox(
                        Icons.local_shipping,
                        deliveryCharges == 0
                            ? "Free Delivery"
                            : "Fast Delivery",
                      ),

                      featureBox(Icons.verified, "Premium Quality"),

                      featureBox(Icons.refresh, "Easy Return"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ================= REVIEWS =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Customer Reviews",

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      ),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPink,
                        ),

                        onPressed: () {
                          addReviewDialog(product);
                        },

                        child: const Text(
                          "Add Review",

                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // ================= REVIEWS LIST =================
                  StreamBuilder<List<ReviewModel>>(
                    stream: controller.getReviews(product.prodId),

                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.all(15),
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Container(
                          margin: const EdgeInsets.only(top: 12),
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: const Center(child: Text("No Reviews Yet")),
                        );
                      }

                      var reviews = snapshot.data!;

                      return Column(
                        children: reviews.map((review) {
                          return Container(
                            margin: const EdgeInsets.only(top: 12),

                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),

                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                // USER + DATE
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: primaryPink
                                              .withOpacity(0.2),

                                          child: Text(
                                            review.userName!
                                                .substring(0, 1)
                                                .toUpperCase(),

                                            style: TextStyle(
                                              color: primaryPink,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 10),

                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,

                                          children: [
                                            Text(
                                              review.userName ?? "User",

                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            Text(
                                              review.time != null
                                                  ? "${review.time!.day}/${review.time!.month}/${review.time!.year}"
                                                  : "",

                                              style: TextStyle(
                                                color: Colors.grey.shade600,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    // RATING
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),

                                      decoration: BoxDecoration(
                                        color: Colors.amber.withOpacity(0.15),

                                        borderRadius: BorderRadius.circular(30),
                                      ),

                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                            size: 16,
                                          ),

                                          const SizedBox(width: 4),

                                          Text(review.rating.toString()),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 14),

                                // COMMENT
                                Text(
                                  review.comment ?? "",

                                  style: TextStyle(
                                    color: Colors.grey.shade700,
                                    height: 1.5,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // STARS
                                Row(
                                  children: List.generate(5, (index) {
                                    return Icon(
                                      Icons.star_rounded,

                                      color: index < review.rating!.round()
                                          ? Colors.amber
                                          : Colors.grey.shade300,

                                      size: 20,
                                    );
                                  }),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // ================= TOTAL =================
                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Column(
                      children: [
                        detailRow(
                          "Subtotal",
                          "Rs ${(finalPrice * quantity).toStringAsFixed(0)}",
                        ),

                        detailRow(
                          "Delivery",
                          deliveryCharges == 0
                              ? "Free"
                              : "Rs ${deliveryCharges.toStringAsFixed(0)}",
                        ),

                        const Divider(),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            const Text(
                              "Total Amount",

                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),

                            Text(
                              "Rs ${totalPrice.toStringAsFixed(0)}",

                              style: TextStyle(
                                color: primaryPink,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= REVIEW DIALOG =================

  void addReviewDialog(product) {
    TextEditingController comment = TextEditingController();

    double rating = 5;

    showDialog(
      context: context,

      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              title: const Text("Add Review"),

              content: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  TextField(
                    controller: comment,

                    maxLines: 3,

                    decoration: const InputDecoration(
                      hintText: "Write your review",
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: List.generate(5, (index) {
                      return IconButton(
                        onPressed: () {
                          setState(() {
                            rating = (index + 1).toDouble();
                          });
                        },

                        icon: Icon(
                          Icons.star,

                          color: index < rating ? Colors.amber : Colors.grey,
                        ),
                      );
                    }),
                  ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text("Cancel"),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: primaryPink),

                  onPressed: () {
                    controller.addReview(
                      productId: product.prodId,

                      userName: "User",

                      comment: comment.text,

                      rating: rating,
                    );

                    Navigator.pop(context);

                    Get.snackbar(
                      "Success",
                      "Review added successfully",
                      backgroundColor: Colors.white,
                    );
                  },

                  child: const Text(
                    "Submit",

                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ================= FEATURE BOX =================

  Widget featureBox(IconData icon, String title) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: primaryPink.withOpacity(0.1),

            shape: BoxShape.circle,
          ),

          child: Icon(icon, color: primaryPink),
        ),

        const SizedBox(height: 8),

        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  // ================= DETAIL ROW =================

  Widget detailRow(String title, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(title, style: TextStyle(color: Colors.grey.shade700)),

          Text(
            value,

            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: color ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
