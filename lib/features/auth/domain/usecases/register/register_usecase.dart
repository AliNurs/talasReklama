import 'package:talas_jarnama/features/auth/domain/entities/login/login_responce_entity.dart';
import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository repository;

  RegisterUsecase({required this.repository});

  Future<LoginResponseEntity> call(RegisterEntity entity) async {
    return await repository.register(entity);
  }
}
