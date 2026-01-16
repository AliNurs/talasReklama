import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/utils/validators.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/reset_password_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/verify_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/login/login_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/login/reset_password_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/register_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/send_code_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register/verify_code_usecase.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/device_cubit.dart';
import 'package:talas_jarnama/injection_container.dart';

class AuthCubit extends Cubit<AuthState> {
  final SendCodeUsecase sendCodeUsecase;
  final VerifyCodeUsecase verifyCodeUsecase;
  final RegisterUsecase registerUsecase;
  final LoginUsecase loginUsecase;
  final ResetPasswordUsecase resetPasswordUsecase;
  final DeviceCubit deviceCubit;

  AuthCubit({
    required this.sendCodeUsecase,
    required this.verifyCodeUsecase,
    required this.registerUsecase,
    required this.loginUsecase,
    required this.resetPasswordUsecase,
    required this.deviceCubit,
  }) : super(AuthInitial());

  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    try {
      final token = await sl<AuthLocalDataSource>().getToken();
      if (token != null && token.isNotEmpty) {
        emit(AuthLoggedIn());
        await deviceCubit.initDeviceRegistration();
      } else {
        emit(AuthGuest());
      }
    } catch (e) {
      print('checkAuthStatus error: $e');
      emit(AuthGuest());
    }
  }

  bool canCreateAd() {
    return state is AuthLoggedIn;
  }

  Future<void> sendCode(String phone) async {
    final phoneError = Validators.validatePhone(phone);
    if (phoneError != null) {
      emit(AuthError(phoneError));
      return;
    }

    emit(AuthLoading());
    try {
      final cleanPhone = phone.replaceAll(RegExp(r'[^\d]'), '');
      await sendCodeUsecase.sendCode(SendCodeEntity(phone: cleanPhone));
      emit(AuthCodeSent());
    } catch (e) {
      emit(AuthError('Код жөнөтүүдө ката кетти'));
    }
  }

  Future<void> startRegistration(RegisterEntity entity) async {
    final phoneError = Validators.validatePhone(entity.phone);
    if (phoneError != null) {
      emit(AuthError(phoneError));
      return;
    }

    final passwordError = Validators.validatePassword(entity.password);
    if (passwordError != null) {
      emit(AuthError(passwordError));
      return;
    }

    final firstNameError = Validators.validateName(entity.firstName);
    if (firstNameError != null) {
      emit(AuthError(firstNameError));
      return;
    }

    emit(AuthLoading());
    try {
      final cleanPhone = entity.phone.replaceAll(RegExp(r'[^\d]'), '');
      final cleanedEntity = RegisterEntity(
        phone: cleanPhone,
        password: entity.password,
        firstName: entity.firstName,
        lastName: entity.lastName,
      );

      await sl<AuthLocalDataSource>().saveRegister(cleanedEntity);
      await sl<AuthLocalDataSource>().savePhone(cleanPhone);

      await sendCodeUsecase.sendCode(SendCodeEntity(phone: cleanPhone));

      emit(AuthCodeSent());
    } catch (e) {
      emit(AuthError('Регистрацияда ката кетти'));
    }
  }

  Future<void> verifyCode(String code) async {
    if (code.length != 6) {
      emit(AuthError('Код 6 санынан турушу керек'));
      return;
    }

    emit(AuthLoading());
    try {
      final phone = await sl<AuthLocalDataSource>().getPhone();
      if (phone == null) {
        emit(AuthError('Телефон табылган жок'));
        return;
      }

      await verifyCodeUsecase.verifyCode(
        VerifyCodePhoneEntity(phone: phone, code: code),
      );

      emit(AuthCodeVerified());
    } catch (e) {
      emit(AuthError('Код туура эмес'));
    }
  }

  Future<void> completeRegistration() async {
    emit(AuthLoading());
    try {
      final register = await sl<AuthLocalDataSource>().getRegister();
      if (register == null) {
        emit(AuthError('Register маалымат табылган жок'));
        return;
      }

      await registerUsecase(register);
      await sl<AuthLocalDataSource>().clearRegisterData();

      emit(AuthLoggedIn());
      await deviceCubit.initDeviceRegistration();
    } on DioException catch (e) {
      final error = e.response?.data;
      if (error is Map && error['phone'] != null) {
        emit(AuthError(error['phone'][0]));
      } else {
        emit(AuthError('Регистрацияда ката кетти'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login(String phone, String password) async {
    final phoneError = Validators.validatePhone(phone);
    if (phoneError != null) {
      emit(AuthError(phoneError));
      return;
    }

    final passwordError = Validators.validatePassword(password);
    if (passwordError != null) {
      emit(AuthError(passwordError));
      return;
    }

    emit(AuthLoading());

    try {
      final cleanPhone = phone.replaceAll(RegExp(r'[^\d]'), '');

      final result = await loginUsecase(
        LoginEntity(phone: cleanPhone, password: password),
      );

      await sl<AuthLocalDataSource>().saveToken(result.access);
      await sl<AuthLocalDataSource>().saveRefreshToken(result.refresh);

      emit(AuthLoggedIn());

      await deviceCubit.initDeviceRegistration();
    } on DioException catch (e) {
      String errorMessage;

      if (e.response?.statusCode == 401) {
        errorMessage = 'Телефон же пароль туура эмес';
      } else if (e.response?.statusCode == 400) {
        errorMessage = 'Сурам туура эмес. Маалыматты текшериңиз';
      } else {
        errorMessage = 'Сервер менен байланышта ката кетти';
      }

      emit(AuthError(errorMessage));
    } catch (e) {
      emit(AuthError('Күтүлбөгөн ката: ${e.toString()}'));
    }
  }

  void loginSuccess() {
    emit(AuthLoggedIn());
  }

  Future<void> logout() async {
    await deviceCubit.disableNotifications();

    await sl<AuthLocalDataSource>().clear();
    emit(AuthGuest());
  }

  Future<void> resetPassword(String phone, String newPassword) async {
    final phoneError = Validators.validatePhone(phone);
    if (phoneError != null) {
      emit(AuthError(phoneError));
      return;
    }

    final passwordError = Validators.validatePassword(newPassword);
    if (passwordError != null) {
      emit(AuthError(passwordError));
      return;
    }

    emit(AuthLoading());
    try {
      final cleanPhone = phone.replaceAll(RegExp(r'[^\d]'), '');
      await resetPasswordUsecase(
        ResetPasswordEntity(phone: cleanPhone, newPassword: newPassword),
      );
      emit(AuthPasswordResetSuccess());
    } on DioException catch (e) {
      final error = e.response?.data;
      if (error is Map && error['detail'] != null) {
        emit(AuthError(error['detail']));
      } else {
        emit(AuthError('Пароль өзгөртүүдө ката кетти'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
