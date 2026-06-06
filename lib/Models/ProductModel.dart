class ProductModel {
  final String prodId;
  final String prodName;
  final double prodPrice;
  final String prodImage;
  final String? prodDescription;
  final String categoryId;
  final double? discount;
  final double? finalPrice;
  final String? material;
  final String? ageGroup;
  final String? washable;
  final String? skinFriendly;
  final double? rating;
  final int? reviewCount;
  final String? deliveryDays;
  final int? stock;
  final String? brand;
  final double? deliveryCharges;
  final String? deliveryType;
  final bool? isFeatured;
  final bool? isAvailable;

  ProductModel({
    required this.prodId,
    required this.prodName,
    required this.prodPrice,
    required this.prodImage,
    required this.prodDescription,
    required this.categoryId,
    this.discount,
    this.finalPrice,
    this.material,
    this.ageGroup,
    this.washable,
    this.skinFriendly,

    this.rating,
    this.reviewCount,

    this.deliveryDays,

    this.stock,

    // 🔥 NEW
    this.brand,
    this.deliveryCharges,
    this.deliveryType,
    this.isFeatured,
    this.isAvailable,
  });

  // ================= TO MAP =================

  Map<String, dynamic> toMap() {
    return {
      'prodId': prodId,
      'prodName': prodName,
      'prodPrice': prodPrice,
      'prodImage': prodImage,
      'prodDescription': prodDescription,
      'categoryId': categoryId,

      'discount': discount,
      'finalPrice': finalPrice,

      'material': material,
      'ageGroup': ageGroup,
      'washable': washable,
      'skinFriendly': skinFriendly,

      'rating': rating,
      'reviewCount': reviewCount,

      'deliveryDays': deliveryDays,

      'stock': stock,

      // 🔥 NEW
      'brand': brand,
      'deliveryCharges': deliveryCharges,
      'deliveryType': deliveryType,
      'isFeatured': isFeatured,
      'isAvailable': isAvailable,
    };
  }

  // ================= FROM MAP =================

  factory ProductModel.fromMap(Map<String, dynamic> json) {
    return ProductModel(
      prodId: json['prodId'],

      prodName: json['prodName'],

      prodPrice: (json['prodPrice'] as num).toDouble(),

      prodImage: json['prodImage'],

      prodDescription: json['prodDescription'],

      categoryId: json['categoryId'],

      // ================= PRICE =================
      discount: json['discount'] != null
          ? (json['discount'] as num).toDouble()
          : null,

      finalPrice: json['finalPrice'] != null
          ? (json['finalPrice'] as num).toDouble()
          : null,

      // ================= EXTRA DETAILS =================
      material: json['material'],

      ageGroup: json['ageGroup'],

      washable: json['washable'],

      skinFriendly: json['skinFriendly'],

      rating: json['rating'] != null
          ? (json['rating'] as num).toDouble()
          : null,

      reviewCount: json['reviewCount'] != null
          ? int.parse(json['reviewCount'].toString())
          : null,

      deliveryDays: json['deliveryDays'],

      stock: json['stock'] != null ? int.parse(json['stock'].toString()) : null,

      // 🔥 NEW
      brand: json['brand'],

      deliveryCharges: json['deliveryCharges'] != null
          ? (json['deliveryCharges'] as num).toDouble()
          : null,

      deliveryType: json['deliveryType'],

      isFeatured: json['isFeatured'],

      isAvailable: json['isAvailable'],
    );
  }
}
