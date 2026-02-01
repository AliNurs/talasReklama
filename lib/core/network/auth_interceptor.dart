import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/injection_container.dart';

class AuthInterceptor extends QueuedInterceptor {
  final AuthLocalDataSource localDataSource;
  final String baseUrl;

  AuthInterceptor({required this.localDataSource, required this.baseUrl});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await localDataSource.getToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      log('🔑 AUTH → ${options.method} ${options.path}');
    } else {
      options.headers.remove('Authorization');
      log('🌍 PUBLIC → ${options.method} ${options.path}');
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    log('🔴 401 ERROR → Начало процесса обновления токена');

    final refreshToken = await localDataSource.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      log('⚠️ Рефреш-токен отсутствует. Инициация Logout.');
      _performLogout();
      return handler.next(err);
    }

    try {
      final dioRefresh = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      log(
        '🔄 Отправка запроса на /auth/refresh/ с токеном: ${refreshToken.substring(0, 10)}...',
      );

      final response = await dioRefresh.post(
        '/auth/refresh/',
        data: {'refresh': refreshToken},
      );

      final newAccessToken = response.data['access'] as String?;
      final newRefreshToken = response.data['refresh'] as String?;

      if (newAccessToken == null) {
        throw Exception('Новый access-токен не получен');
      }

      await localDataSource.saveToken(newAccessToken);
      if (newRefreshToken != null) {
        await localDataSource.saveRefreshToken(newRefreshToken);
        log('✅ Токены успешно обновлены (Rotation: YES)');
      } else {
        log('✅ Access-токен обновлен (Rotation: NO)');
      }

      final options = err.requestOptions;
      options.headers['Authorization'] = 'Bearer $newAccessToken';

      log('🔁 Повтор исходного запроса: ${options.path}');

      final retryResponse = await _retry(options);
      return handler.resolve(retryResponse);
    } on DioException catch (refreshErr) {
      log(
        '❌ Ошибка при обновлении токена: ${refreshErr.response?.statusCode} ${refreshErr.response?.data}',
      );

      if (refreshErr.response?.statusCode == 400 ||
          refreshErr.response?.statusCode == 401 ||
          refreshErr.response?.statusCode == 403) {
        _performLogout();
      }
      return handler.next(err);
    } catch (e) {
      log('❌ Неизвестная ошибка при рефреше: $e');
      return handler.next(err);
    }
  }

  Future<void> _performLogout() async {
    try {
      await localDataSource.clear();
      if (sl.isRegistered<AuthCubit>()) {
        sl<AuthCubit>().logout();
      }
    } catch (e) {
      log('⚠️ Ошибка при выполнении _performLogout: $e');
    }
  }

  Future<Response> _retry(RequestOptions requestOptions) {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );

    return Dio(BaseOptions(baseUrl: baseUrl)).request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
}
