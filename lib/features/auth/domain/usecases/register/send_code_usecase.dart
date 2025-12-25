import 'package:talas_jarnama/features/auth/domain/entities/register/send_code_entity.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class SendCodeUsecase {
  final AuthRepository repository;

  SendCodeUsecase({required this.repository});

  Future<void> sendCode(SendCodeEntity entity) async {
    await repository.sendCode(entity);
  }
}
