class ContactModel {
  String? id;
  String name;
  String email;
  String message;
  DateTime createdAt;
  String? userId;
  bool isRead;

  ContactModel({
    this.id,
    required this.name,
    required this.email,
    required this.message,
    required this.createdAt,
    this.userId,
    this.isRead = false,
  });

  // ================= FROM FIRESTORE =================
  factory ContactModel.fromMap(Map<String, dynamic> map, String docId) {
    return ContactModel(
      id: docId,
      name: map["name"] ?? "",
      email: map["email"] ?? "",
      message: map["message"] ?? "",
      userId: map["userId"],
      isRead: map["isRead"] ?? false,
      createdAt: map["createdAt"] != null
          ? (map["createdAt"] as dynamic).toDate()
          : DateTime.now(),
    );
  }

  // ================= TO FIRESTORE =================
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "message": message,
      "userId": userId,
      "isRead": isRead,
      "createdAt": createdAt,
    };
  }

  // ================= COPY WITH =================
  ContactModel copyWith({
    String? id,
    String? name,
    String? email,
    String? message,
    DateTime? createdAt,
    String? userId,
    bool? isRead,
  }) {
    return ContactModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
      isRead: isRead ?? this.isRead,
    );
  }
}