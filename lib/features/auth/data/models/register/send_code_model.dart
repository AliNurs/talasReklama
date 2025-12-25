class SendCodeModel {
  final String phone;

  SendCodeModel({required this.phone});

  factory SendCodeModel.fromJson(Map<String, dynamic> json) {
    return SendCodeModel(phone: json['phone']);
  }

  Map<String, dynamic> toJson() {
    return {'phone': phone};
  }
}
