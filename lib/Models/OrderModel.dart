import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  String orderId;
  String userId;
  String userName;
  List items;
  double subtotal;
  double deliveryCharges;
  double total;
  String address;
  String phone;
  String email;
  String paymentMethod;
  String status;
  String trackingId;
  String adminNote;
  DateTime orderDate;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.userName,
    required this.items,
    required this.subtotal,
    required this.deliveryCharges,
    required this.total,
    required this.address,
    required this.phone,
    required this.email,
    required this.paymentMethod,
    required this.status,
    required this.trackingId,
    required this.adminNote,
    required this.orderDate,
  });

  Map<String, dynamic> toMap() {
    return {
      "orderId": orderId,
      "userId": userId,
      "userName": userName,
      "items": items,
      "subtotal": subtotal,
      "deliveryCharges": deliveryCharges,
      "total": total,
      "address": address,
      "phone": phone,
      "email": email,
      "paymentMethod": paymentMethod,
      "status": status,
      "trackingId": trackingId,
      "adminNote": adminNote,
      "orderDate": orderDate,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> data) {
    return OrderModel(
      orderId: data["orderId"] ?? "",
      userId: data["userId"] ?? "",
      userName: data["userName"] ?? "Unknown User",
      items: data["items"] ?? [],
      subtotal: (data["subtotal"] ?? 0).toDouble(),
      deliveryCharges: (data["deliveryCharges"] ?? 0).toDouble(),
      total: (data["total"] ?? 0).toDouble(),
      address: data["address"] ?? "",
      phone: data["phone"] ?? "",
      email: data["email"] ?? "",
      paymentMethod: data["paymentMethod"] ?? "",
      status: data["status"] ?? "Pending",
      trackingId: data["trackingId"] ?? "",
      adminNote: data["adminNote"] ?? "",
      orderDate: data["orderDate"] != null
          ? (data["orderDate"] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}