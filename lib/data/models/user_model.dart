class UserModel {
  String? username;
  final String email;
  final String password;
  final String? id;
  final bool? isVerified;

  UserModel({
    this.username = '',
    required this.email,
    required this.password,
    this.id,
    this.isVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['name'],
      email: json['email'],
      password: json['password'],
      id: json['_id'],
      isVerified: json['isVerified'],
    );
  }

  Map<String, dynamic> toJson() => {
    'name': username,
    'email': email,
    'password': password,
  };
}
