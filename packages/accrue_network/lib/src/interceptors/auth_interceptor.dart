import 'dart:async';

import 'package:dio/dio.dart';

abstract class TokenProvider {
  const TokenProvider();

  Future<String?> getAccessToken();
  Future<bool> isTokenExpired();
}

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.tokenProvider,
    required this.refreshToken,
  });

  final Dio dio;
  final TokenProvider tokenProvider;
  final Future<String?> Function() refreshToken;

  Completer<void>? _refreshing;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final access = await tokenProvider.getAccessToken();
    if (access != null &&
        access.isNotEmpty &&
        !options.path.contains('/sign-in') &&
        !options.path.contains('/refresh-token') &&
        !options.path.contains('/sign-up')) {
      options.headers['Authorization'] = 'Bearer $access';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final status = err.response?.statusCode ?? 0;
    final req = err.requestOptions;

    // Avoid loops in /sign-in and only handle 401s.
    final isAuthPath =
        req.path.contains('/sign-in') ||
        req.path.contains('/refresh-token') ||
        req.path.contains('/sign-up');
    if (status != 401 || isAuthPath) return handler.next(err);

    try {
      if (_refreshing == null) {
        _refreshing = Completer<void>();
        final String? newToken = await refreshToken();
        _refreshing?.complete();
        _refreshing = null;

        if (newToken != null && newToken.isNotEmpty) {
          // Replay request with new token.
          final Response<dynamic> clone = await _retryWithToken(req, newToken);
          return handler.resolve(clone);
        }
      } else {
        await _refreshing!.future; // Wait for the current refresh to finish.
        final access = await tokenProvider.getAccessToken();
        if (access != null && access.isNotEmpty) {
          final clone = await _retryWithToken(req, access);
          return handler.resolve(clone);
        }
      }
    } catch (_) {
      // if refresh fails, let the 401 through
    }

    return handler.next(err);
  }

  Future<Response<dynamic>> _retryWithToken(RequestOptions req, String token) {
    final opts = Options(
      method: req.method,
      headers: {...req.headers, 'Authorization': 'Bearer $token'},
      responseType: req.responseType,
      contentType: req.contentType,
      followRedirects: req.followRedirects,
      receiveDataWhenStatusError: req.receiveDataWhenStatusError,
      validateStatus: req.validateStatus,
      sendTimeout: req.sendTimeout,
      receiveTimeout: req.receiveTimeout,
    );

    return dio.request(
      req.path,
      data: req.data,
      queryParameters: req.queryParameters,
      options: opts,
      cancelToken: req.cancelToken,
      onSendProgress: req.onSendProgress,
      onReceiveProgress: req.onReceiveProgress,
    );
  }
}
