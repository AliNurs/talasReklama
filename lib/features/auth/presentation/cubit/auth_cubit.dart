import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/verify_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/register_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/send_code_usecase.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/verify_code_usecase.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/injection_container.dart';

class AuthCubit extends Cubit<AuthState> {
  final SendCodeUsecase sendCodeUsecase;
  final VerifyCodeUsecase verifyCodeUsecase;
  final RegisterUsecase registerUsecase;

  AuthCubit({
    required this.sendCodeUsecase,
    required this.verifyCodeUsecase,
    required this.registerUsecase,
  }) : super(AuthInitial());

  /// 📲 Код жөнөтүү
  Future<void> sendCode(String phone) async {
    emit(AuthLoading());
    try {
      await sendCodeUsecase.sendCode(SendCodeEntity(phone: phone));
      emit(AuthCodeSent());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  /// 🧾 Регистрацияны баштоо (маалыматты сактап + SMS)
  Future<void> startRegistration(RegisterEntity entity) async {
    emit(AuthLoading());
    try {
      await sl<AuthLocalDataSource>().saveRegister(entity);
      await sl<AuthLocalDataSource>().savePhone(entity.phone);

      await sendCodeUsecase.sendCode(SendCodeEntity(phone: entity.phone));

      emit(AuthCodeSent());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  /// ✅ Кодду текшерүү
  Future<void> verifyCode(String code) async {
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
      emit(AuthError(e.toString()));
    }
  }

  /// 🟢 Регистрацияны толук бүтүрүү
  Future<void> completeRegistration() async {
    emit(AuthLoading());
    try {
      final register = await sl<AuthLocalDataSource>().getRegister();

      if (register == null) {
        emit(AuthError('Register маалымат табылган жок'));
        return;
      }

      await registerUsecase(register);
      await sl<AuthLocalDataSource>().clear();

      emit(AuthRegistered());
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
}
