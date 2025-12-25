import 'package:talas_jarnama/features/auth/domain/entities/login/reset_password_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUsecase {
  final AuthRepository repository;

  ResetPasswordUsecase({required this.repository});

  Future<void> call(ResetPasswordEntity entity) async {
    await repository.resetPassword(entity);
  }
}
