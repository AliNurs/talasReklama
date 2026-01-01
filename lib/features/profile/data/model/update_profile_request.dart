class UpdateProfileRequest {
  final String username;
  final String phone;

  UpdateProfileRequest({required this.username, required this.phone});

  Map<String, dynamic> toJson() {
    return {'username': username, 'phone': phone};
  }
}
