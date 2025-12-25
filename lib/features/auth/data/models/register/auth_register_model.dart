class AuthRegisterModel {
  final String phone;
  final String password;
  final String? firstName;
  final String? lastName;

  AuthRegisterModel({
    required this.phone,
    required this.password,
    this.firstName,
    this.lastName,
  });

  factory AuthRegisterModel.fromJson(Map<String, dynamic> json) {
    return AuthRegisterModel(
      phone: json['phone'],
      password: json['password'],
      firstName: json['first_name'],
      lastName: json['last_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'password': password,
      'first_name': firstName,
      'last_name': lastName,
    };
  }
}
