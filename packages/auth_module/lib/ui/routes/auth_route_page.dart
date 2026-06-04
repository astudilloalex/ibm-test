import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:auth_module/src/application/auth_session_provider.dart';
import 'package:auth_module/src/application/user_service.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_bloc.dart';
import 'package:auth_module/ui/pages/sign_in/sign_in_page.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/sign_up_page.dart';
import 'package:auth_module/ui/routes/auth_route_name.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class AuthRoutePage {
  const AuthRoutePage();

  List<RouteBase> get routes {
    return <RouteBase>[
      GoRoute(
        path: AuthRoutePath.signIn,
        name: AuthRouteName.signIn,
        builder: (context, state) => BlocProvider(
          create: (context) => SignInBloc(
            userService: GetIt.I<UserService>(),
            secureStorageService: GetIt.I<SecureStorageService>(),
            authSessionProvider: GetIt.I<AuthSessionProvider>(),
            user: state.extra as User?,
          ),
          child: const SignInPage(),
        ),
      ),
      GoRoute(
        path: AuthRoutePath.signUp,
        name: AuthRouteName.signUp,
        builder: (context, state) => BlocProvider(
          create: (context) => SignUpBloc(
            countryService: GetIt.I<CountryService>(),
            personDocumenttypeService: GetIt.I<PersonDocumentTypeService>(),
            userService: GetIt.I<UserService>(),
          ),
          child: const SignUpPage(),
        ),
      ),
    ];
  }
}
