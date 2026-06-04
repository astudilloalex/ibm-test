import 'package:accrue_network/src/providers/app_company_provider.dart';
import 'package:dio/dio.dart';

class CompanyInterceptor extends Interceptor {
  CompanyInterceptor({required this.companyProvider});

  final CompanyProvider companyProvider;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final companyCode = await companyProvider.getCompanyCode();
    if (companyCode != null && companyCode.isNotEmpty) {
      options.headers['company-code'] = companyCode;
    }
    handler.next(options);
  }
}
