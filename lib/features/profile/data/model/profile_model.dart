class ProfileModel {
  final String username;
  final String phone;
  final String avatar;

  ProfileModel({
    required this.username,
    required this.phone,
    required this.avatar,
  });

  Map<String, dynamic> toJson() {
    return {'username': username, 'phone': phone, 'avatar': avatar};
  }

  /// Create model from JSON map
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      username: json['username'] ?? '',
      phone: json['phone'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }
}
