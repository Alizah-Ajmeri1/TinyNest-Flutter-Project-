import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/ProductController.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/UserPanel/ProductDetailScreen.dart';
import 'package:miniproject/UserPanel/CartScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});
  final ProductController productController = Get.find<ProductController>();
  final UIController uiController = Get.find<UIController>();
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),
      appBar: AppBar(
        title: const Text(
          "Wishlist",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Obx(() {
        if (productController.wishlistItems.isEmpty) {
          return const Center(child: Text("No items in wishlist"));
        }
        return ListView.builder(
          itemCount: productController.wishlistItems.length,
          itemBuilder: (context, index) {
            var product = productController.wishlistItems[index];
            double price = double.tryParse(product.prodPrice.toString()) ?? 0;
            double discount = double.tryParse(product.discount.toString()) ?? 0;
            bool hasDiscount = discount > 0;
            double finalPrice = hasDiscount
                ? price - (price * discount / 100)
                : price;

            return GestureDetector(
              onTap: () {
                Get.to(
                  () => ProductDetailScreen(
                    product: product,
                    categoryName:
                        productController.categoryMap[product.categoryId] ??
                        "Category",
                  ),
                );
              },

              child: Container(
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                      ),
                      child: Image.memory(
                        base64Decode(product.prodImage),
                        width: 110,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.prodName,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Rs ${finalPrice.toStringAsFixed(0)}",
                              style: TextStyle(
                                color: primaryPink,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            if (hasDiscount)
                              Text(
                                "Rs ${price.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),

                            const SizedBox(height: 10),

                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryPink,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),

                                    onPressed: () {
                                      final user =
                                          FirebaseAuth.instance.currentUser;

                                      if (user == null) {
                                        Get.snackbar(
                                          "Login Required",
                                          "Please login first",
                                        );
                                        return;
                                      }

                                      if (uiController.isInCart(
                                        product.prodId,
                                      )) {
                                        Get.snackbar(
                                          "Already Added 🛒",
                                          "Already in cart",
                                        );
                                        return;
                                      }

                                      uiController.addToCart(product.prodId);

                                      Get.snackbar("Added 🛒", "Added to cart");

                                      Get.to(() => CartScreen());
                                    },

                                    child: const Text(
                                      "Add To Cart",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 8),

                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(10),
                                  ),

                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),

                                    onPressed: () {
                                      productController.toggleWishlist(product);

                                      Get.snackbar(
                                        "Removed ❤️",
                                        "Removed from wishlist",
                                      );
                                    },
                                  ),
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
          },
        );
      }),
    );
  }
}
