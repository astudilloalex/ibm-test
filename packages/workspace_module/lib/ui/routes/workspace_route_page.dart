import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:subscription_module/subscription_module.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/create_company_page.dart';
import 'package:workspace_module/ui/pages/empty_workspace/empty_workspace_page.dart';
import 'package:workspace_module/ui/pages/select_workspace/select_workspace_page.dart';
import 'package:workspace_module/ui/pages/workspace_gate/bloc/workspace_gate_bloc.dart';
import 'package:workspace_module/ui/pages/workspace_gate/workspace_gate_page.dart';
import 'package:workspace_module/ui/routes/workspace_route_name.dart';

class WorkspaceRoutePage {
  const WorkspaceRoutePage();

  List<RouteBase> get routes {
    return [
      GoRoute(
        path: WorkspaceRoutePath.gate,
        name: WorkspaceRouteName.gate,
        builder: (context, state) => BlocProvider(
          create: (context) => WorkspaceGateBloc(
            companyService: GetIt.instance<CompanyService>(),
            subscriptionService: GetIt.instance<SubscriptionService>(),
          ),
          child: const WorkspaceGatePage(),
        ),
      ),
      GoRoute(
        path: WorkspaceRoutePath.empty,
        name: WorkspaceRouteName.empty,
        builder: (context, state) => const EmptyWorkspacePage(),
      ),
      GoRoute(
        path: WorkspaceRoutePath.select,
        name: WorkspaceRouteName.select,
        builder: (context, state) => const SelectWorkspacePage(),
      ),
      GoRoute(
        path: WorkspaceRoutePath.createCompany,
        name: WorkspaceRouteName.createCompany,
        builder: (context, state) => BlocProvider(
          create: (context) => CreateCompanyBloc(
            countryService: GetIt.instance<CountryService>(),
            personDocumentTypeService:
                GetIt.instance<PersonDocumentTypeService>(),
            companyService: GetIt.instance<CompanyService>(),
          ),
          child: const CreateCompanyPage(),
        ),
      ),
    ];
  }
}
