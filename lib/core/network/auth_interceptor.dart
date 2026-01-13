import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';

/// Interceptor для автоматической отправки токена и обновления через refresh token
class AuthInterceptor extends Interceptor {
  final AuthLocalDataSource localDataSource;
  final String baseUrl;

  AuthInterceptor({required this.localDataSource, required this.baseUrl});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await localDataSource.getToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
        log('🔑 Token added to request: ${options.path}');
      } else {
        log('⚠️ No token found for request: ${options.path}');
      }
    } catch (e) {
      log('⚠️ Error getting token: $e');
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Если получили 401 (Unauthorized), пробуем обновить токен
    if (err.response?.statusCode == 401) {
      log('🔄 Token expired (401), attempting refresh...');

      try {
        final refreshToken = await localDataSource.getRefreshToken();
        if (refreshToken != null && refreshToken.isNotEmpty) {
          // Создаем отдельный Dio для refresh запроса (без interceptor'ов)
          final refreshDio = Dio(BaseOptions(baseUrl: baseUrl));

          final response = await refreshDio.post(
            '/auth/refresh/',
            data: {'refresh': refreshToken},
          );

          if (response.statusCode == 200) {
            final newAccessToken = response.data['access'];
            await localDataSource.saveToken(newAccessToken);
            log('✅ Token refreshed successfully');

            final opts = err.requestOptions;
            opts.headers['Authorization'] = 'Bearer $newAccessToken';

            // Создаем новый Dio для повторного запроса
            final retryDio = Dio(BaseOptions(baseUrl: baseUrl));
            final cloneReq = await retryDio.fetch(opts);
            return handler.resolve(cloneReq);
          }
        } else {
          log('❌ No refresh token available');
        }
      } catch (e) {
        log('❌ Token refresh failed: $e');
        // Если обновление не удалось, очищаем токены
        await localDataSource.clearToken();
      }
    }

    return handler.next(err);
  }
}





/**


 class AuthInterceptor extends Interceptor {
  final AuthLocalDataSource localDataSource;
  final Dio refreshDio;

  bool _isRefreshing = false;
  Completer<void>? _refreshCompleter;

  AuthInterceptor({required this.localDataSource, required this.refreshDio});

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // ❗ не трогаем refresh-запрос
    if (err.requestOptions.path.contains('/auth/refresh')) {
      return handler.next(err);
    }

    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    if (_isRefreshing) {
      await _refreshCompleter!.future;
    } else {
      _isRefreshing = true;
      _refreshCompleter = Completer();

      try {
        await _refreshToken();
        _refreshCompleter!.complete();
      } catch (e) {
        _refreshCompleter!.completeError(e);
        await localDataSource.clearToken();
        return handler.next(err);
      } finally {
        _isRefreshing = false;
      }
    }

    final newToken = await localDataSource.getToken();
    err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

    return handler.resolve(await refreshDio.fetch(err.requestOptions));
  }

  Future<void> _refreshToken() async {
    final refresh = await localDataSource.getRefreshToken();
    if (refresh == null || refresh.isEmpty) {
      throw Exception('No refresh token');
    }

    final response = await refreshDio.post(
      '/auth/refresh/',
      data: {'refresh': refresh},
      options: Options(headers: {'Authorization': null}),
    );

    await localDataSource.saveToken(response.data['access']);
    await localDataSource.saveRefreshToken(response.data['refresh']);
  }
}
 
 
 */