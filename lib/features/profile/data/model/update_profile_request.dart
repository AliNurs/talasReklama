class UpdateProfileRequest {
  final String firstName;
  final String lastName;
  final String tgUsername;
  final String? avatar;
  final String phone;

  UpdateProfileRequest({
    required this.firstName,
    required this.lastName,
    required this.tgUsername,
    this.avatar,
    required this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'tg_username': tgUsername,
      // if (avatar != null) 'avatar': avatar,
      // 'phone': phone,
    };
  }
}
