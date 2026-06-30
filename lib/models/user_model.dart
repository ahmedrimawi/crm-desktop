class UserModel {
  final int id;
  final String fullName;
  final String email;
  final String roleName;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.roleName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      fullName: json["full_name"],
      email: json["email"],
      roleName: json["role_name"] ?? "",
    );
  }
}