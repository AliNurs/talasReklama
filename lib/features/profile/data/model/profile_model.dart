class ProfileModel {
  final String username;
  final String phone;
  final String avatar;
  final String firstName;
  final String lastName;

  ProfileModel({
    required this.username,
    required this.phone,
    required this.avatar,
    required this.firstName,
    required this.lastName,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'phone': phone,
      'avatar': avatar,
      'first_name': firstName,
      'last_name': lastName,
    };
  }

  /// Create model from JSON map
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      username: json['tg_username'] ?? '',
      phone: json['phone'] ?? '',
      avatar: json['avatar'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
    );
  }
}
