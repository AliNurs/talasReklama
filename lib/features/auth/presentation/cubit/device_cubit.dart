import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/register_device_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/unregister_device_usecase.dart';

part 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final RegisterDeviceUseCase registerDevice;
  final UnregisterDeviceUseCase unregisterDevice;
  final FirebaseMessaging messaging;

  DeviceCubit({
    required this.registerDevice,
    required this.unregisterDevice,
    required this.messaging,
  }) : super(DeviceInitial()) {
    messaging.onTokenRefresh.listen((newToken) {
      print('////////////////////TOKEN REFRESHED: $newToken');
      _reRegister(newToken);
    });
  }

  Future<void> initDeviceRegistration() async {
    print('///////////// DeviceCubit.initDeviceRegistration CALLED');

    emit(DeviceLoading());

    await messaging.requestPermission(alert: true, badge: true, sound: true);

    final token = await messaging.getToken();

    print('//////////////FCM TOKEN: $token');

    if (token == null) {
      emit(const DeviceError('FCM token null'));
      return;
    }

    final device = DeviceEntity(token: token, deviceType: _getPlatformType());

    final result = await registerDevice(device);

    result.fold(
      (f) => emit(DeviceError(f.message ?? 'error')),
      (_) => emit(DeviceRegistered(token)),
    );
  }

  Future<void> _reRegister(String newToken) async {
    final device = DeviceEntity(
      token: newToken,
      deviceType: _getPlatformType(),
    );
    await registerDevice(device);
  }

  Future<void> disableNotifications() async {
    emit(DeviceLoading());
    final token = await messaging.getToken();
    if (token == null) {
      emit(const DeviceError('Нет токена для удаления'));
      return;
    }

    final result = await unregisterDevice(token);
    result.fold(
      (failure) => emit(DeviceError(failure.message ?? 'Ошибка удаления')),
      (_) {
        emit(DeviceUnregistered());
      },
    );
  }

  String _getPlatformType() {
    return 'android';
  }
}
