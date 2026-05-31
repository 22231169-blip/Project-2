class UserModel {
  int userId;
  String fullName;
  String email;
  String role;
  String createdAt;

  UserModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.role,
    this.createdAt = '',
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: int.parse(json['user_id'].toString()),
      fullName: json['full_name'].toString(),
      email: json['email'].toString(),
      role: json['role'].toString(),
      createdAt: json['created_at']?.toString() ?? '',
    );
  }
}
