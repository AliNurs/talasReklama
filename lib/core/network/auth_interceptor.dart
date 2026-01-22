import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talas_jarnama/features/auth/data/datasource/register/auth_local_datasource.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalDataSource localDataSource;
  final String baseUrl;

  AuthInterceptor({required this.localDataSource, required this.baseUrl});

  bool _isRefreshing = false;
  final List<Function(String token)> _refreshSubscribers = [];

  void _subscribeTokenRefresh(Function(String token) callback) {
    _refreshSubscribers.add(callback);
  }

  void _onRefreshed(String token) {
    for (final callback in _refreshSubscribers) {
      callback(token);
    }
    _refreshSubscribers.clear();
  }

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
      // 🔥 ВАЖНО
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

    final refreshToken = await localDataSource.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      await localDataSource.clearToken();
      return handler.next(err);
    }

    // ⛔ если уже идёт refresh — ждём
    if (_isRefreshing) {
      _subscribeTokenRefresh((token) async {
        final requestOptions = err.requestOptions;
        requestOptions.headers['Authorization'] = 'Bearer $token';

        final clone = await Dio(
          BaseOptions(baseUrl: baseUrl),
        ).fetch(requestOptions);

        handler.resolve(clone);
      });

      return;
    }

    _isRefreshing = true;

    try {
      final dio = Dio(BaseOptions(baseUrl: baseUrl));

      final response = await dio.post(
        '/auth/refresh/',
        data: {'refresh': refreshToken},
      );

      final newToken = response.data['access'] as String;

      await localDataSource.saveToken(newToken);

      _isRefreshing = false;
      _onRefreshed(newToken);

      final requestOptions = err.requestOptions;
      requestOptions.headers['Authorization'] = 'Bearer $newToken';

      final retryResponse = await Dio(
        BaseOptions(baseUrl: baseUrl),
      ).fetch(requestOptions);

      return handler.resolve(retryResponse);
    } catch (e) {
      _isRefreshing = false;
      await localDataSource.clearToken();
      return handler.next(err);
    }
  }
}
