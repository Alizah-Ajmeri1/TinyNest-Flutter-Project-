import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:miniproject/Controllers/UIController.dart';
import 'package:miniproject/Models/ProductModel.dart';
import 'package:miniproject/Models/ReviewModel.dart';
class ProductController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final UIController uiController = Get.find<UIController>();
 var productList = <ProductModel>[].obs;
  var categoryMap = <String, String>{}.obs;
  @override
  void onInit() {
    super.onInit();
    FetchProduct();
    FetchCategories();
  }
  // ================= ADD PRODUCT =================
  Future<void> AddProduct({
    required String ProductName,
    required String ProductPrice,
    required Uint8List ProductImage,
    required String prodDescription,
    required String CategoryId,

    // ================= EXTRA DETAILS =================
    required String material,
    required String ageGroup,
    required String washable,
    required String skinFriendly,
    required String deliveryDays,
    required String stock,

    // 🔥 NEW
    required String brand,
    required String deliveryCharges,
    required String deliveryType,
    required bool isFeatured,
    required bool isAvailable,

    // ================= OPTIONAL =================
    String? discount,
    String? rating,
    String? reviewCount,
  }) async {
    try {
      final image = base64Encode(ProductImage);

      double price = double.parse(ProductPrice);

      double? disc = (discount != null && discount.isNotEmpty)
          ? double.parse(discount)
          : null;

      double? finalPrice;

      if (disc != null) {
        finalPrice = price - (price * disc / 100);
      }

      DocumentReference docRef = firestore.collection("products").doc();

      ProductModel newProduct = ProductModel(
        prodId: docRef.id,

        prodName: ProductName,

        prodPrice: price,

        prodImage: image,

        prodDescription: prodDescription,

        categoryId: CategoryId,

        // ================= PRICE =================
        discount: disc,

        finalPrice: finalPrice,

        // ================= EXTRA DETAILS =================
        material: material,

        ageGroup: ageGroup,

        washable: washable,

        skinFriendly: skinFriendly,

        deliveryDays: deliveryDays,

        stock: int.tryParse(stock),

        rating: rating != null && rating.isNotEmpty
            ? double.tryParse(rating)
            : null,

        reviewCount: reviewCount != null && reviewCount.isNotEmpty
            ? int.tryParse(reviewCount)
            : null,

        // 🔥 NEW
        brand: brand,

        deliveryCharges: deliveryCharges.isNotEmpty
            ? double.tryParse(deliveryCharges)
            : 0,

        deliveryType: deliveryType,

        isFeatured: isFeatured,

        isAvailable: isAvailable,
      );

      await docRef.set(newProduct.toMap());

      Get.snackbar("Success", "Product Added Successfully");

      FetchProduct();
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // ================= FETCH PRODUCTS =================

  Future<void> FetchProduct() async {
    try {
      QuerySnapshot snapshot = await firestore.collection("products").get();

      var prodList = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // ================= FORCE PRODUCT ID =================

        data["prodId"] = doc.id;

        return ProductModel.fromMap(data);
      }).toList();

      productList.value = prodList;
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // ================= FETCH CATEGORIES =================

  Future<void> FetchCategories() async {
    try {
      QuerySnapshot snapshot = await firestore.collection("categories").get();

      Map<String, String> tempMap = {};

      for (var doc in snapshot.docs) {
        var data = doc.data() as Map<String, dynamic>;

        tempMap[data["catgId"]] = data["catgName"];
      }

      categoryMap.value = tempMap;
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // ================= DELETE PRODUCT =================

  Future<void> deleteProduct(String id) async {
    try {
      await firestore.collection("products").doc(id).delete();

      Get.snackbar("Deleted", "Product removed");

      FetchProduct();
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // ================= UPDATE PRODUCT =================

  Future<void> updateProduct({
    required String id,
    required String name,
    required String price,
    required String prodDescription,

    // ================= EXTRA DETAILS =================
    required String material,
    required String ageGroup,
    required String washable,
    required String skinFriendly,
    required String deliveryDays,
    required String stock,

    // 🔥 NEW
    required String brand,
    required String deliveryCharges,
    required String deliveryType,
    required bool isFeatured,
    required bool isAvailable,

    // ================= OPTIONAL =================
    String? discount,
    String? rating,
    String? reviewCount,

    Uint8List? newImage,
  }) async {
    try {
      double p = double.parse(price);

      double? d = (discount != null && discount.isNotEmpty)
          ? double.parse(discount)
          : null;

      double? finalPrice;

      if (d != null) {
        finalPrice = p - (p * d / 100);
      }

      Map<String, dynamic> data = {
        // ================= BASIC =================
        "prodName": name,

        "prodPrice": p,

        "prodDescription": prodDescription,

        // ================= PRICE =================
        "discount": d,

        "finalPrice": finalPrice,

        // ================= EXTRA DETAILS =================
        "material": material,

        "ageGroup": ageGroup,

        "washable": washable,

        "skinFriendly": skinFriendly,

        "deliveryDays": deliveryDays,

        "stock": int.tryParse(stock),

        "rating": rating != null && rating.isNotEmpty
            ? double.tryParse(rating)
            : null,

        "reviewCount": reviewCount != null && reviewCount.isNotEmpty
            ? int.tryParse(reviewCount)
            : null,

        // 🔥 NEW
        "brand": brand,

        "deliveryCharges": deliveryCharges.isNotEmpty
            ? double.tryParse(deliveryCharges)
            : 0,

        "deliveryType": deliveryType,

        "isFeatured": isFeatured,

        "isAvailable": isAvailable,
      };

      if (newImage != null) {
        data["prodImage"] = base64Encode(newImage);
      }

      await firestore.collection("products").doc(id).update(data);

      Get.snackbar("Updated", "Product Updated Successfully");

      FetchProduct();
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // ================= CATEGORY NAME =================

  String getCategoryName(String categoryId) {
    return categoryMap[categoryId] ?? "Unknown";
  }

  // ================= FILTER PRODUCTS =================

  List<ProductModel> getProductsByCategory(String categoryId) {
    return productList.where((p) => p.categoryId == categoryId).toList();
  }

  // ================= FEATURED PRODUCTS =================

  List<ProductModel> getFeaturedProducts() {
    return productList.where((p) => p.isFeatured == true).toList();
  }

  // ================= AVAILABLE PRODUCTS =================

  List<ProductModel> getAvailableProducts() {
    return productList.where((p) => p.isAvailable == true).toList();
  }

  // ================= OUT OF STOCK =================

  List<ProductModel> getOutOfStockProducts() {
    return productList.where((p) => p.stock == null || p.stock == 0).toList();
  }

  // ================= REVIEWS =================

  // ADD REVIEW
  Future<void> addReview({
    required String productId,
    required String userName,
    required String comment,
    required double rating,
  }) async {
    try {
      DocumentReference docRef = firestore.collection("reviews").doc();

      ReviewModel review = ReviewModel(
        reviewId: docRef.id,
        productId: productId,
        userName: userName,
        comment: comment,
        rating: rating,
        time: DateTime.now(),
      );

      await docRef.set(review.toMap());

      Get.snackbar("Success", "Review Added Successfully");
    } catch (e) {
      Get.snackbar("Error", "$e");
    }
  }

  // GET REVIEWS
  Stream<List<ReviewModel>> getReviews(String productId) {
    return firestore
        .collection("reviews")
        .where("productId", isEqualTo: productId)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return ReviewModel.fromMap(doc.data(), doc.id);
          }).toList();
        });
  }

  // ================= CART =================

  RxList<ProductModel> cartList = <ProductModel>[].obs;

  // CHECK
  bool isInCart(ProductModel product) {
    return cartList.any((item) => item.prodId == product.prodId);
  }

  // ADD
  void addToCart(ProductModel product) {
    bool exists = isInCart(product);

    if (exists) {
      Get.snackbar("Already Added 🛒", "${product.prodName} already in cart");

      return;
    }

    cartList.add(product);
    

    Get.snackbar("Success 🛒", "${product.prodName} added to cart");
  }

  // REMOVE
  void removeFromCart(ProductModel product) {
    cartList.removeWhere((item) => item.prodId == product.prodId);
  }

  // CLEAR
  void clearCart() {
    cartList.clear();
    uiController.cartCount.value = 0;
  }

  // ================= WISHLIST =================

  RxList<ProductModel> wishlistItems = <ProductModel>[].obs;

  // CHECK WISHLIST
  bool isWishlisted(ProductModel product) {
    return wishlistItems.any((item) => item.prodId == product.prodId);
  }

  // TOGGLE WISHLIST (IMPORTANT FIX)
  void toggleWishlist(ProductModel product) {
    if (isWishlisted(product)) {
      wishlistItems.removeWhere((item) => item.prodId == product.prodId);
    } else {
      wishlistItems.add(product);
    }
     uiController.wishlistCount.value = wishlistItems.length;
  }

  // REMOVE
  void removeFromWishlist(String productId) {
    wishlistItems.removeWhere((item) => item.prodId == productId);
      uiController.wishlistCount.value = wishlistItems.length;
  }
  
}
