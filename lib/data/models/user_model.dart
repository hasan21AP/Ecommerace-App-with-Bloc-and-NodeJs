class UserModel {
  String? username;
  final String? email;
  final String? password;
  final String? id;
  final bool? isVerified;
  final String? verificationCode;

  UserModel({
    this.username = '',
    this.email,
    this.password,
    this.id,
    this.isVerified,
    this.verificationCode,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['name'],
      email: json['email'],
      password: json['password'],
      id: json['_id'],
      isVerified: json['isVerified'],
      verificationCode: json['code'],
    );
  }

  Map<String, dynamic> toJson() => {
    'name': username,
    'email': email,
    'password': password,
    'code': verificationCode,
  };
}
