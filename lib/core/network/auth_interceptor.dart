import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/injection_container.dart';

/// Отказоустойчивый интерцептор для обработки авторизации и обновления токенов.
/// Использует QueuedInterceptor для обеспечения последовательного обновления токенов
/// и предотвращения множественных запросов на рефреш при параллельных 401 ошибках.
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
    // Обрабатываем только 401 ошибку (Unauthorized)
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    log('🔴 401 ERROR → Начало процесса обновления токена');

    final refreshToken = await localDataSource.getRefreshToken();

    // Если рефреш-токена нет, принудительный разлогин
    if (refreshToken == null || refreshToken.isEmpty) {
      log('⚠️ Рефреш-токен отсутствует. Инициация Logout.');
      _performLogout();
      return handler.next(err);
    }

    try {
      // Создаем отдельный экземпляр Dio для рефреш-запроса,
      // чтобы избежать зацикливания интерцептора.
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

      // На основе анализа логов: бэкенд ожидает тело с ключом "refresh"
      final response = await dioRefresh.post(
        '/auth/refresh/',
        data: {'refresh': refreshToken},
      );

      // Backend может прислать новый Refresh Token (Rotation strategy)
      final newAccessToken = response.data['access'] as String?;
      final newRefreshToken = response.data['refresh'] as String?;

      if (newAccessToken == null) {
        throw Exception('Новый access-токен не получен');
      }

      // Сохраняем новые токены
      await localDataSource.saveToken(newAccessToken);
      if (newRefreshToken != null) {
        await localDataSource.saveRefreshToken(newRefreshToken);
        log('✅ Токены успешно обновлены (Rotation: YES)');
      } else {
        log('✅ Access-токен обновлен (Rotation: NO)');
      }

      // Переповторяем исходный запрос с новым токеном
      final options = err.requestOptions;
      options.headers['Authorization'] = 'Bearer $newAccessToken';

      log('🔁 Повтор исходного запроса: ${options.path}');

      // Используем новый инстанс для повтора или текущий (но без интерцепторов,
      // чтобы не попасть в бесконечный 401 если новый токен тоже протухший
      // — хотя это маловероятно для свежего токена)
      final retryResponse = await _retry(options);
      return handler.resolve(retryResponse);
    } on DioException catch (refreshErr) {
      log(
        '❌ Ошибка при обновлении токена: ${refreshErr.response?.statusCode} ${refreshErr.response?.data}',
      );

      // Если рефреш-токен невалиден (400, 401, 403), разлогиниваем пользователя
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

  /// Метод для принудительного разлогина и очистки данных
  Future<void> _performLogout() async {
    try {
      // Очищаем локальное хранилище
      await localDataSource.clear();
      // Вызываем логаут в Cubit для обновления UI
      if (sl.isRegistered<AuthCubit>()) {
        sl<AuthCubit>().logout();
      }
    } catch (e) {
      log('⚠️ Ошибка при выполнении _performLogout: $e');
    }
  }

  /// Утилита для повторного выполнения запроса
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
