part of 'device_cubit.dart';

abstract class DeviceState extends Equatable {
  const DeviceState();

  @override
  List<Object?> get props => [];
}

class DeviceInitial extends DeviceState {
  const DeviceInitial();
}

class DeviceLoading extends DeviceState {
  const DeviceLoading();
}

class DeviceRegistered extends DeviceState {
  final String token;

  const DeviceRegistered(this.token);

  @override
  List<Object?> get props => [token];
}

class DeviceUnregistered extends DeviceState {
  const DeviceUnregistered();
}

class DeviceError extends DeviceState {
  final String message;

  const DeviceError(this.message);

  @override
  List<Object?> get props => [message];
}
