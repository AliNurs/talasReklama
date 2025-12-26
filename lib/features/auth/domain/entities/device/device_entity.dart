import 'package:equatable/equatable.dart';

class DeviceEntity extends Equatable {
  final String token;
  final String deviceType;

  const DeviceEntity({required this.token, required this.deviceType});

  @override
  List<Object?> get props => [token, deviceType];

  @override
  bool get stringify => true;

  DeviceEntity copyWith({String? token, String? deviceType}) {
    return DeviceEntity(
      token: token ?? this.token,
      deviceType: deviceType ?? this.deviceType,
    );
  }
}
