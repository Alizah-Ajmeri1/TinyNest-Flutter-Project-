import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  String? reviewId;
  String? productId;
  String? userName;
  double? rating;
  String? comment;
  DateTime? time;

  ReviewModel({
    this.reviewId,
    this.productId,
    this.userName,
    this.rating,
    this.comment,
    this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      "reviewId": reviewId,
      "productId": productId,
      "userName": userName,
      "rating": rating,
      "comment": comment,
      "time": time,
    };
  }

  factory ReviewModel.fromMap(
    Map<String, dynamic> map,
    String id,
  ) {
    return ReviewModel(
      reviewId: id,
      productId: map["productId"],
      userName: map["userName"],
      rating: (map["rating"] ?? 0).toDouble(),
      comment: map["comment"],
      time: map["time"] != null
          ? (map["time"] as Timestamp).toDate()
          : null,
    );
  }
}