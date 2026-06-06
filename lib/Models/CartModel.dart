class CartModel {
  String productId;
  String name;
  String image;
  double price;
  int quantity;
  double total;

  CartModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.total,
  });

  Map<String, dynamic> toMap() {
    return {
      "productId": productId,
      "name": name,
      "image": image,
      "price": price,
      "quantity": quantity,
      "total": total,
    };
  }
}