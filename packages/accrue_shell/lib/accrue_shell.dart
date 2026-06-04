/// AccrueShell - Reusable shell layout with BLoC integration.
///
/// This package provides [AccrueShellScaffold], a reusable layout component
/// that connects to BLoCs for workspace, subscription, and auth modules.
library;

// Application - BLoC
export 'src/application/bloc/shell_bloc.dart';
export 'src/application/bloc/shell_event.dart';
export 'src/application/bloc/shell_state.dart';

// Domain - Entities
export 'src/domain/entities/shell_data.dart';

// UI - Widgets
export 'src/ui/routes/shell_route_page.dart';
export 'src/ui/widgets/accrue_shell_scaffold.dart';
