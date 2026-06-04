import 'package:accrue_app/ui/pages/splash/bloc/splash_bloc.dart';
import 'package:accrue_app/ui/pages/splash/bloc/splash_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_module/workspace_module.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state.authStatus == AuthStatus.authenticated) {
          context.go(WorkspaceRoutePath.gate);
        } else if (state.authStatus == AuthStatus.unauthenticated) {
          context.go(AuthRoutePath.signIn);
        }
      },
      child: const Scaffold(body: LottieLoading()),
    );
  }
}
