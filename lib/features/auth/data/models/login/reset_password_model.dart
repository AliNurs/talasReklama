class ResetPasswordModel {
  final String phone;
  final String newPassword;

  ResetPasswordModel({required this.phone, required this.newPassword});

  Map<String, dynamic> toJson() {
    return {"phone": phone, "new_password": newPassword};
  }
}
