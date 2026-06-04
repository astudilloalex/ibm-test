import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:subscription_module/src/application/subscription_plan_service.dart';
import 'package:subscription_module/src/application/subscription_service.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_bloc.dart';
import 'package:subscription_module/ui/pages/subscription_plans/subscription_plans_page.dart';
import 'package:subscription_module/ui/routes/subscription_route_name.dart';

class SubscriptionRoutePage {
  const SubscriptionRoutePage();

  List<RouteBase> get routes {
    return <RouteBase>[
      GoRoute(
        path: SubscriptionRoutePath.plans,
        name: SubscriptionRouteName.plans,
        builder: (context, state) => BlocProvider(
          create: (context) => SubscriptionPlansBloc(
            subscriptionPlanService: GetIt.I<SubscriptionPlanService>(),
            subscriptionService: GetIt.I<SubscriptionService>(),
          ),
          child: const SubscriptionPlansPage(),
        ),
      ),
    ];
  }
}
