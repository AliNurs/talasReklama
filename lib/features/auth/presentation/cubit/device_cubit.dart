import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/services/constant/notification_constants.dart';
import 'package:talas_jarnama/core/services/push/push_service.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/register_device_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/unregister_device_usecase.dart';

part 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final RegisterDeviceUseCase registerDeviceUseCase;
  final UnregisterDeviceUseCase unregisterDeviceUseCase;
  final PushService pushService;

  DeviceCubit({
    required this.registerDeviceUseCase,
    required this.unregisterDeviceUseCase,
    required this.pushService,
  }) : super(const DeviceInitial()) {
    _listenToTokenRefresh();
  }

  void _listenToTokenRefresh() {}

  Future<void> initDeviceRegistration() async {
    if (kDebugMode) {
      print('🔄 DeviceCubit.initDeviceRegistration started');
    }

    emit(const DeviceLoading());

    try {
      final token = await pushService.getToken();

      if (token == null || token.isEmpty) {
        emit(const DeviceError(NotificationConstants.tokenNotFound));
        return;
      }

      if (kDebugMode) {
        print('🔑 FCM Token obtained: $token');
      }

      final device = DeviceEntity(token: token, deviceType: _getPlatformType());

      final result = await registerDeviceUseCase(device);

      result.fold(
        (failure) {
          if (kDebugMode) {
            print('❌ Device registration failed: ${failure.message}');
          }
          emit(
            DeviceError(
              failure.message ?? NotificationConstants.registrationFailed,
            ),
          );
        },
        (_) {
          if (kDebugMode) {
            print('✅ Device registered successfully');
          }
          emit(DeviceRegistered(token));
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Unexpected error in device registration: $e');
      }
      emit(DeviceError('Күтүлбөгөн ката: ${e.toString()}'));
    }
  }

  Future<void> reRegisterDevice(String newToken) async {
    if (kDebugMode) {
      print('🔄 Re-registering device with new token');
    }

    final device = DeviceEntity(
      token: newToken,
      deviceType: _getPlatformType(),
    );

    final result = await registerDeviceUseCase(device);

    result.fold(
      (failure) {
        if (kDebugMode) {
          print('❌ Device re-registration failed: ${failure.message}');
        }
      },
      (_) {
        if (kDebugMode) {
          print('✅ Device re-registered successfully');
        }
        emit(DeviceRegistered(newToken));
      },
    );
  }

  Future<void> disableNotifications() async {
    if (kDebugMode) {
      print('🔕 Disabling notifications');
    }

    emit(const DeviceLoading());

    try {
      final token = pushService.currentToken ?? await pushService.getToken();

      if (token == null || token.isEmpty) {
        emit(const DeviceError(NotificationConstants.tokenNotFound));
        return;
      }

      final result = await unregisterDeviceUseCase(token);

      result.fold(
        (failure) {
          if (kDebugMode) {
            print('❌ Device unregistration failed: ${failure.message}');
          }
          emit(DeviceError(failure.message ?? 'Өчүрүүдө ката кетти'));
        },
        (_) {
          if (kDebugMode) {
            print('✅ Device unregistered successfully');
          }
          emit(const DeviceUnregistered());
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Unexpected error in device unregistration: $e');
      }
      emit(DeviceError('Күтүлбөгөн ката: ${e.toString()}'));
    }
  }

  String _getPlatformType() {
    if (Platform.isIOS) {
      return NotificationConstants.deviceTypeIos;
    }
    return NotificationConstants.deviceTypeAndroid;
  }
}
