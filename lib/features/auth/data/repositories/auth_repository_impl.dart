import 'package:talas_jarnama/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:talas_jarnama/features/auth/data/models/auth_register_model.dart';
import 'package:talas_jarnama/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<void> register(AuthRegisterModel model) {
    return remote.register(model);
  }
}
