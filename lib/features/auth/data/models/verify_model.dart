class VerifyPhoneModel {
  final String phone;
  final String code;
  VerifyPhoneModel({required this.phone, required this.code});

  factory VerifyPhoneModel.fromJson(Map<String, dynamic> json) {
    return VerifyPhoneModel(phone: json['phone'], code: json['code']);
  }

  Map<String, dynamic> toJson() {
    return {'phone': phone, 'code': code};
  }
}
