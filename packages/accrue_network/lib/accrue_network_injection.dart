import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_network/accrue_network.dart'
    show Dio, Response, kAuthority, kPort, kScheme, kUrl;
import 'package:accrue_network/src/dio_http_client.dart';
import 'package:accrue_network/src/http_client.dart';
import 'package:accrue_network/src/providers/app_company_provider.dart';
import 'package:accrue_network/src/providers/app_token_provider.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:get_it/get_it.dart';

class AccrueNetworkInjection {
  const AccrueNetworkInjection._();

  static Future<void> register({bool overrideExisting = false}) async {
    final GetIt getIt = GetIt.I;
    InjectionUtil.registerLazySingleton<HttpClient>(
      getIt,
      () => DioHttpClient.create(
        baseUri: Uri(scheme: kScheme, host: kAuthority, port: kPort),
        refreshToken: _refreshTokenCallback,
        tokenProvider: AppTokenProvider(getIt<SecureStorageService>()),
        companyProvider: AppCompanyProvider(getIt<SecureStorageService>()),
        enableLogging: true,
      ),
    );
  }
}

Future<String?> _refreshTokenCallback() async {
  try {
    final SecureStorageService storage = GetIt.I<SecureStorageService>();
    final String? refreshToken = await storage.getRefreshToken();

    if (refreshToken == null) return null;

    final Response<Map<String, dynamic>> response = await Dio().post(
      '$kUrl/api/v1/user/refresh-token',
      data: {'refreshToken': refreshToken},
    );

    final String? newAccessToken =
        (response.data?['data'] as Map<String, dynamic>)['accessToken']
            as String?;
    final String? newRefreshToken =
        (response.data?['data'] as Map<String, dynamic>)['refreshToken']
            as String?;

    if (newAccessToken == null || newRefreshToken == null) return null;

    await storage.saveRefreshToken(newRefreshToken);
    await storage.saveAccessToken(newAccessToken);

    return newAccessToken;
  } catch (e) {
    return null;
  }
}
