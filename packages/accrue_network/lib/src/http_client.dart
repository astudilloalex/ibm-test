import 'dart:typed_data';

import 'package:meta/meta.dart';

@immutable
abstract class HttpClient {
  const HttpClient();

  Future<ResponseT> get<ResponseT>(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
  });

  Future<ResponseT> post<ResponseT>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
    ProgressListener? onSendProgress,
    ProgressListener? onReceiveProgress,
  });

  Future<ResponseT> put<ResponseT>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
  });

  Future<ResponseT> delete<ResponseT>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
  });

  Future<ResponseT> patch<ResponseT>(
    String path, {
    Object? data,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
  });

  Future<ResponseT> upload<ResponseT>(
    String path, {
    required Map<String, Object> fields,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
    ProgressListener? onSendProgress,
    ProgressListener? onReceiveProgress,
  });

  Future<Uint8List> download(
    String path, {
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    CancelTokenRef? cancelToken,
    ProgressListener? onReceiveProgress,
  });
}

class CancelTokenRef {
  CancelTokenRef(this.inner);

  Object? inner;
}

typedef ProgressListener = void Function(int count, int total);
