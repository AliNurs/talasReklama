import 'package:talas_jarnama/features/auth/domain/entities/register/register_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase {
  final AuthRepository repository;

  RegisterUsecase({required this.repository});

  Future<void> call(RegisterEntity entity) async {
    await repository.register(entity);
  }
}
