import 'dart:async';

import 'package:accrue_network/src/interceptors/auth_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTokenProvider extends Mock implements TokenProvider {}

class _TestAdapter implements HttpClientAdapter {
  _TestAdapter(this._onFetch);

  final Future<ResponseBody> Function(RequestOptions options) _onFetch;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return _onFetch(options);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthInterceptor', () {
    late _MockTokenProvider tokenProvider;

    setUp(() {
      tokenProvider = _MockTokenProvider();
    });

    test('attaches bearer token to outgoing requests when available', () async {
      when(() => tokenProvider.getAccessToken()).thenAnswer((_) async => 'abc');

      final dio = Dio(BaseOptions(baseUrl: 'https://example.com'));
      dio
        ..httpClientAdapter = _TestAdapter((options) async {
          expect(options.headers['Authorization'], equals('Bearer abc'));
          return ResponseBody.fromString(
            '{}',
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        })
        ..interceptors.add(
          AuthInterceptor(
            dio: dio,
            tokenProvider: tokenProvider,
            refreshToken: () async => null,
          ),
        );

      final response = await dio.get<Map<String, dynamic>>('/test');
      expect(response.data, equals(<String, dynamic>{}));
    });

    test('refreshes token and retries the request on 401 responses', () async {
      int tokenFetches = 0;
      when(() => tokenProvider.getAccessToken()).thenAnswer((_) async {
        tokenFetches += 1;
        return tokenFetches == 1 ? 'old-token' : 'new-token';
      });

      int attempts = 0;
      final capturedHeaders = <String?>[];

      late final Dio dio;
      dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
        ..httpClientAdapter = _TestAdapter((options) async {
          capturedHeaders.add(options.headers['Authorization'] as String?);
          attempts += 1;
          if (attempts == 1) {
            return ResponseBody.fromString(
              'unauthorized',
              401,
              headers: {
                Headers.contentTypeHeader: [Headers.textPlainContentType],
              },
            );
          }
          return ResponseBody.fromString(
            '{"status":"ok"}',
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        });
      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          tokenProvider: tokenProvider,
          refreshToken: () async => 'new-token',
        ),
      );

      final response = await dio.get<Map<String, dynamic>>('/secure');
      expect(response.data, equals(<String, dynamic>{'status': 'ok'}));
      expect(capturedHeaders, equals(['Bearer old-token', 'Bearer new-token']));
      expect(tokenFetches, equals(2));
    });

    test('does not attempt refresh for authentication endpoints', () async {
      when(
        () => tokenProvider.getAccessToken(),
      ).thenAnswer((_) async => 'token');

      var refreshCalled = false;

      final dio = Dio(BaseOptions(baseUrl: 'https://example.com'));
      dio
        ..httpClientAdapter = _TestAdapter((options) async {
          return ResponseBody.fromString(
            'unauthorized',
            401,
            headers: {
              Headers.contentTypeHeader: [Headers.textPlainContentType],
            },
          );
        })
        ..interceptors.add(
          AuthInterceptor(
            dio: dio,
            tokenProvider: tokenProvider,
            refreshToken: () async {
              refreshCalled = true;
              return 'token';
            },
          ),
        );

      await expectLater(
        dio.get<Map<String, dynamic>>('/sign-in'),
        throwsA(isA<DioException>()),
      );
      expect(refreshCalled, isFalse);
    });
  });
}
