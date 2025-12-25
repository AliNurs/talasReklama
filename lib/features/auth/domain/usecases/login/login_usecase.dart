import 'package:talas_jarnama/features/auth/domain/entities/login/login_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase({required this.repository});

  Future<LoginResponseEntity> call(LoginEntity entity) {
    return repository.login(entity);
  }
}
