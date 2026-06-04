import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/src/application/services/company_service.dart';
import 'package:accrue_directory/src/application/services/country_service.dart';
import 'package:accrue_directory/src/application/services/permission_service.dart';
import 'package:accrue_directory/src/application/services/person_document_type_service.dart';
import 'package:accrue_directory/src/application/services/role_service.dart';
import 'package:accrue_directory/src/domain/repositories/i_company_repository.dart';
import 'package:accrue_directory/src/domain/repositories/i_country_repository.dart';
import 'package:accrue_directory/src/domain/repositories/i_permission_repository.dart';
import 'package:accrue_directory/src/domain/repositories/i_person_document_type_repository.dart';
import 'package:accrue_directory/src/domain/repositories/i_role_repository.dart';
import 'package:accrue_directory/src/infrastructure/repositories/http_company_repository.dart';
import 'package:accrue_directory/src/infrastructure/repositories/http_country_repository.dart';
import 'package:accrue_directory/src/infrastructure/repositories/http_permission_repository.dart';
import 'package:accrue_directory/src/infrastructure/repositories/http_person_document_type_repository.dart';
import 'package:accrue_directory/src/infrastructure/repositories/http_role_repository.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:get_it/get_it.dart';

class AccrueDirectoryInjection {
  const AccrueDirectoryInjection._();

  static Future<void> register({bool overrideExisting = false}) async {
    final GetIt getIt = GetIt.I;

    // Repositories
    InjectionUtil.registerLazySingleton<ICompanyRepository>(
      getIt,
      () => HttpCompanyRepository(getIt<HttpClient>()),
    );
    InjectionUtil.registerLazySingleton<ICountryRepository>(
      getIt,
      () => HttpCountryRepository(getIt<HttpClient>()),
    );
    InjectionUtil.registerLazySingleton<IPermissionRepository>(
      getIt,
      () => HttpPermissionRepository(getIt<HttpClient>()),
    );
    InjectionUtil.registerLazySingleton<IPersonDocumentTypeRepository>(
      getIt,
      () => HttpPersonDocumentTypeRepository(getIt<HttpClient>()),
    );
    InjectionUtil.registerLazySingleton<IRoleRepository>(
      getIt,
      () => HttpRoleRepository(getIt<HttpClient>()),
    );

    // Services
    InjectionUtil.registerFactory<CompanyService>(
      getIt,
      () => CompanyService(getIt<ICompanyRepository>()),
    );
    InjectionUtil.registerFactory<CountryService>(
      getIt,
      () => CountryService(getIt<ICountryRepository>()),
    );
    InjectionUtil.registerFactory<PermissionService>(
      getIt,
      () => PermissionService(getIt<IPermissionRepository>()),
    );
    InjectionUtil.registerFactory<PersonDocumentTypeService>(
      getIt,
      () => PersonDocumentTypeService(getIt<IPersonDocumentTypeRepository>()),
    );
    InjectionUtil.registerFactory<RoleService>(
      getIt,
      () => RoleService(getIt<IRoleRepository>()),
    );
  }
}
