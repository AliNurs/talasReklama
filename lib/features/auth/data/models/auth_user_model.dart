class AuthUserModel {
  final String? email;
  final String? username;
  final String phone;
  final String? tgUsername;
  final String? avatar;
  final bool showPhoneFlag;

  AuthUserModel({
    this.email,
    this.username,
    required this.phone,
    this.tgUsername,
    this.avatar,
    required this.showPhoneFlag,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      email: json['email'],
      username: json['username'],
      phone: json['phone'] ?? '',
      tgUsername: json['tg_username'],
      avatar: json['avatar'],
      showPhoneFlag: json['show_phone_flag'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'username': username,
      'phone': phone,
      'tg_username': tgUsername,
      'avatar': avatar,
      'show_phone_flag': showPhoneFlag,
    };
  }
}
