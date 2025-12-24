class AuthLoginrModel {
  final String phone;
  final String password;

  AuthLoginrModel({required this.phone, required this.password});

  factory AuthLoginrModel.fromJson(Map<String, dynamic> json) {
    return AuthLoginrModel(phone: json['phone'], password: json['password']);
  }

  Map<String, dynamic> toJson() {
    return {'phone': phone, 'password': password};
  }
}
