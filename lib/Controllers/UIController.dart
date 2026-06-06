import 'package:get/get.dart';
class UIController extends GetxController {
  RxList<String> wishlistIds = <String>[].obs;
  RxList<String> cartIds = <String>[].obs;
  RxInt wishlistCount = 0.obs;
  RxInt cartCount = 0.obs;
  // ================= WISHLIST =================
  bool isInWishlist(String productId) {
    return wishlistIds.contains(productId);
  }
  void addToWishlist(String productId) {
    if (!wishlistIds.contains(productId)) {
      wishlistIds.add(productId);
      wishlistCount.value = wishlistIds.length;
    }
  }
  void removeFromWishlist(String productId) {
    wishlistIds.remove(productId);
    wishlistCount.value = wishlistIds.length;
  }
  // ================= CART =================
  bool isInCart(String productId) {
    return cartIds.contains(productId);
  }
  void addToCart(String productId) {
    if (!cartIds.contains(productId)) {
      cartIds.add(productId);
      cartCount.value = cartIds.length;
    }
  }
  void removeFromCart(String productId) {
    cartIds.remove(productId);
    cartCount.value = cartIds.length;
  }
}