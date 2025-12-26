import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';

class DeviceModel extends DeviceEntity {
  const DeviceModel({required super.token, required super.deviceType});

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    return DeviceModel(
      token: json['token'] as String,
      deviceType: json['device_type'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'device_type': deviceType};
  }

  factory DeviceModel.fromEntity(DeviceEntity entity) {
    return DeviceModel(token: entity.token, deviceType: entity.deviceType);
  }

  DeviceEntity toEntity() {
    return DeviceEntity(token: token, deviceType: deviceType);
  }
}
