class UserModel {
  final String userId;
  final String userName;
  final String userEmail;
  final String userPassword;
  final bool isAdmin;

  UserModel({
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.userPassword,
    required this.isAdmin
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'userPassword': userPassword,
      'isAdmin': false
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'],
      userName: json['userName'],
      userEmail: json['userEmail'],
      userPassword: json['userPassword'],
      isAdmin: json['isAdmin'],
    );
  }
}