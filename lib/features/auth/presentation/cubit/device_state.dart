part of 'device_cubit.dart';

abstract class DeviceState extends Equatable {
  const DeviceState();

  @override
  List<Object?> get props => [];
}

class DeviceInitial extends DeviceState {}

class DeviceLoading extends DeviceState {}

class DeviceRegistered extends DeviceState {
  final String token;
  const DeviceRegistered(this.token);

  @override
  List<Object?> get props => [token];
}

class DeviceUnregistered extends DeviceState {}

class DeviceError extends DeviceState {
  final String message;
  const DeviceError(this.message);

  @override
  List<Object?> get props => [message];
}
