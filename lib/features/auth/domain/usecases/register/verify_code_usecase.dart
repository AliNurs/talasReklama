import 'package:talas_jarnama/features/auth/domain/entities/register/verify_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class VerifyCodeUsecase {
  final AuthRepository repository;

  VerifyCodeUsecase({required this.repository});

  Future<void> verifyCode(VerifyCodePhoneEntity entity) async {
    await repository.verifyCode(entity);
  }
}
