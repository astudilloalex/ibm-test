import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_bloc.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_state.dart';
import 'package:auth_module/ui/pages/sign_in/widgets/sign_in_card.dart';
import 'package:auth_module/ui/routes/auth_route_name.dart';
import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocListener<SignInBloc, SignInState>(
      listenWhen: (previous, current) {
        return previous.failure != current.failure ||
            previous.isLoading != current.isLoading ||
            previous.authSession != current.authSession;
      },
      listener: (context, state) {
        if (state.isLoading) {
          context.loaderOverlay.show();
        } else {
          context.loaderOverlay.hide();
        }
        // Handle failure
        if (state.authSession != null) {
          context.goNamed(AccrueRouteName.workspaceGate);
          return;
        }
        if (state.failure == null || state.isLoading) return;
        AppTopSnackBar.error(
          context,
          message: state.failure!.localizedMessage(
            AppLocalizations.of(context)!,
          ),
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: GradientBackground(
            child: Center(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                shrinkWrap: true,
                children: [
                  SizedBox(height: 16.0.h),
                  Text(
                    AppLocalizations.of(context)!.appName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppColors.white
                          : AppColors.darkJungleGreen,
                    ),
                  ),
                  const SizedBox(height: 32.0),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400.0),
                      child: const SignInCard(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text.rich(
                    TextSpan(
                      style: TextStyle(
                        color: isDark
                            ? AppColors.cadetGrey
                            : AppColors.davysGrey,
                      ),
                      children: [
                        TextSpan(
                          text:
                              '${AppLocalizations.of(context)!.doNotHaveAnAccount} ',
                        ),
                        TextSpan(
                          text: AppLocalizations.of(context)!.signUp,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primary,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.goNamed(AuthRouteName.signUp);
                            },
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.0.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
