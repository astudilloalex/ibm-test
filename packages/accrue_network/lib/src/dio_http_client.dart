import 'dart:io';
import 'dart:typed_data';

import 'package:accrue_network/src/http_client.dart' as accrue;
import 'package:accrue_network/src/interceptors/auth_interceptor.dart';
import 'package:accrue_network/src/interceptors/company_interceptor.dart';
import 'package:accrue_network/src/interceptors/logging_interceptor.dart';
import 'package:accrue_network/src/providers/app_company_provider.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DioHttpClient implements accrue.HttpClient {
  const DioHttpClient._(this._dio);

  final Dio _dio;

  factory DioHttpClient.create({
    required Uri baseUri,
    Duration connectTimeout = const Duration(seconds: 10),
    Duration sendTimeout = const Duration(seconds: 30),
    Duration receiveTimeout = const Duration(seconds: 30),
    Map<String, String>? defaultHeaders,
    TokenProvider? tokenProvider,
    CompanyProvider? companyProvider,
    Future<String?> Function()? refreshToken,
    bool enableLogging = false,
    List<int>? pinnedSha256,
  }) {
    final BaseOptions options = BaseOptions(
      baseUrl: baseUri.toString(),
      connectTimeout: connectTimeout,
      sendTimeout: sendTimeout,
      receiveTimeout: receiveTimeout,
      headers: defaultHeaders,
      contentType: 'application/json',
    );
    final Dio dio = Dio(options);
    // Adapter & pinning (mobile/desktop only)
    if (!kIsWeb && pinnedSha256 != null && pinnedSha256.isNotEmpty) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final HttpClient httpClient = HttpClient(
          context: SecurityContext.defaultContext,
        );
        // Implement pinning in your HttpClient (e.g., http_certificate_pinning package or manual verification)
        return httpClient;
      };
    }
    // Auth interceptor (Bearer + refresh)
    if (tokenProvider != null && refreshToken != null) {
      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          tokenProvider: tokenProvider,
          refreshToken: refreshToken,
        ),
      );
    }
    // Company interceptor (Company-Code)
    if (companyProvider != null) {
      dio.interceptors.add(
        CompanyInterceptor(companyProvider: companyProvider),
      );
    }
    dio.interceptors.add(
      RetryInterceptor(
        dio: dio,
        logPrint: enableLogging ? print : null,
        retryDelays: const [
          Duration(milliseconds: 300),
          Duration(seconds: 1),
          Duration(seconds: 2),
        ],
        retryEvaluator: (e, attempt) {
          final type = e.type;
          // Retry on timeouts, connection and 5xx
          if (type == DioExceptionType.connectionTimeout ||
              type == DioExceptionType.sendTimeout ||
              type == DioExceptionType.receiveTimeout ||
              type == DioExceptionType.connectionError) {
            return true;
          }
          final status = e.response?.statusCode ?? 0;
          if (status >= 500 && status < 600) return true;
          return false;
        },
      ),
    );
    if (enableLogging) {
      dio.interceptors.add(LoggingInterceptor());
    }
    return DioHttpClient._(dio);
  }

  @override
  Future<T> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
  }) async {
    final Response<T> res = await _dio.delete<T>(
      path,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
      cancelToken: _asCancelToken(cancelToken),
    );
    return res.data as T;
  }

  @override
  Future<Uint8List> download(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
    accrue.ProgressListener? onReceiveProgress,
  }) async {
    final Response<List<int>> res = await _dio.get<List<int>>(
      path,
      queryParameters: query,
      options: Options(headers: headers, responseType: ResponseType.bytes),
      cancelToken: _asCancelToken(cancelToken),
      onReceiveProgress: onReceiveProgress,
    );
    return Uint8List.fromList(res.data ?? <int>[]);
  }

  @override
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
  }) async {
    final Response<T> res = await _dio.get<T>(
      path,
      queryParameters: query,
      options: Options(headers: headers),
      cancelToken: _asCancelToken(cancelToken),
    );
    return res.data as T;
  }

  @override
  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
    accrue.ProgressListener? onSendProgress,
    accrue.ProgressListener? onReceiveProgress,
  }) async {
    final Response<T> res = await _dio.post<T>(
      path,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
      cancelToken: _asCancelToken(cancelToken),
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return res.data as T;
  }

  @override
  Future<T> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
  }) async {
    final Response<T> res = await _dio.put<T>(
      path,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
      cancelToken: _asCancelToken(cancelToken),
    );
    return res.data as T;
  }

  @override
  Future<T> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
  }) async {
    final Response<T> res = await _dio.patch<T>(
      path,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
      cancelToken: _asCancelToken(cancelToken),
    );
    return res.data as T;
  }

  @override
  Future<T> upload<T>(
    String path, {
    required Map<String, Object> fields,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    accrue.CancelTokenRef? cancelToken,
    accrue.ProgressListener? onSendProgress,
    accrue.ProgressListener? onReceiveProgress,
  }) async {
    final formData = FormData.fromMap(fields);
    final Response<T> res = await _dio.post<T>(
      path,
      data: formData,
      queryParameters: query,
      options: Options(headers: headers, contentType: 'multipart/form-data'),
      cancelToken: _asCancelToken(cancelToken),
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return res.data as T;
  }

  CancelToken? _asCancelToken(accrue.CancelTokenRef? ref) {
    if (ref == null) return null;
    if (ref.inner is CancelToken) return ref.inner! as CancelToken;
    final token = CancelToken();
    ref.inner = token;
    return token;
  }
}
