class FcmModel {
  final String token;
  final String deviceType;

  FcmModel({required this.token, required this.deviceType});

  factory FcmModel.fromJson(Map<String, dynamic> json) =>
      FcmModel(token: json['token'], deviceType: json['device_type']);

  Map<String, dynamic> toJson() => {'token': token, 'device_type': deviceType};
}
