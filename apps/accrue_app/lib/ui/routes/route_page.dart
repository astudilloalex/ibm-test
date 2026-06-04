import 'package:accounting_module/accounting_module.dart';
import 'package:accrue_app/ui/pages/splash/bloc/splash_bloc.dart';
import 'package:accrue_app/ui/pages/splash/splash_page.dart';
import 'package:accrue_app/ui/routes/route_name.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_shell/accrue_shell.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:auth_module/auth_module.dart';
import 'package:dashboard_module/dashboard_module.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:subscription_module/subscription_module.dart';
import 'package:workspace_module/workspace_module.dart';

class RoutePage {
  const RoutePage();

  GoRouter get routes {
    return GoRouter(
      initialLocation: RoutePath.splash,
      routes: [
        GoRoute(
          path: RoutePath.splash,
          name: RouteName.splash,
          builder: (context, state) => BlocProvider(
            create: (context) => SplashBloc(
              secureStorageService: GetIt.instance<SecureStorageService>(),
              userService: GetIt.instance<UserService>(),
              authSessionProvider: GetIt.instance<AuthSessionProvider>(),
            ),
            child: const SplashPage(),
          ),
        ),
        ...const AuthRoutePage().routes,
        ShellRoute(
          builder: (context, state, child) =>
              ShellRoutePage(state: state, child: child),
          routes: [
            ...const WorkspaceRoutePage().routes,
            GoRoute(
              path: '/:companyCode',
              redirect: (context, state) {
                final String? code = state.pathParameters['companyCode'];
                if (code != null && state.uri.path == '/$code') {
                  return '/$code/${AccrueRoutePath.dashboard}';
                }
                return null;
              },
              routes: [
                ...const DashboardRoutePage().routes,
                ...const AccountingRoutePage().routes,
              ],
            ),
            ...const SubscriptionRoutePage().routes,
          ],
        ),
      ],
    );
  }
}
