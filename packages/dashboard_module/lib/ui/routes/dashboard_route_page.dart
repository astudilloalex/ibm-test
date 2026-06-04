import 'package:dashboard_module/ui/pages/dashboard/dashboard_page.dart';
import 'package:dashboard_module/ui/routes/dashboard_route_name.dart';
import 'package:go_router/go_router.dart';

class DashboardRoutePage {
  const DashboardRoutePage();

  List<RouteBase> get routes {
    return <RouteBase>[
      GoRoute(
        path: DashboardRoutePath.dashboard,
        name: DashboardRouteName.dashboard,
        builder: (context, state) => const DashboardPage(),
      ),
    ];
  }
}
