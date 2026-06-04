import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_card.dart';
import 'package:auth_module/ui/routes/auth_route_name.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocListener<SignUpBloc, SignUpState>(
      listenWhen: (previous, current) {
        return previous.failure != current.failure ||
            previous.isLoading != current.isLoading;
      },
      listener: (context, state) {
        if (state.isLoading) {
          context.loaderOverlay.show();
        } else {
          context.loaderOverlay.hide();
        }
        if (state.user != null) {
          AppTopSnackBar.success(
            context,
            message: AppLocalizations.of(context)!.userRegisteredSuccessfully,
          );
          context.goNamed(AuthRouteName.signIn, extra: state.user);
          return;
        }
        hideAppMaterialBanner(context);
        if (state.failure == null || state.isLoading) return;
        AppTopSnackBar.error(
          context,
          message: state.failure!.localizedMessage(
            AppLocalizations.of(context)!,
          ),
          onTap: state.failure!.canReload
              ? () {
                  context.read<SignUpBloc>().add(const InitSignUpEvent());
                }
              : null,
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [
                              AppColors.primary.withValues(alpha: 0.05),
                              AppColors.darkBackground,
                              AppColors.darkBackground,
                            ]
                          : [
                              AppColors.primary.withValues(alpha: 0.05),
                              AppColors.white,
                              AppColors.white,
                            ],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.5,
                  height: MediaQuery.sizeOf(context).height * 0.5,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(9999),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: -MediaQuery.sizeOf(context).width * 0.25,
                top: -MediaQuery.sizeOf(context).height * 0.25,
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.5,
                  height: MediaQuery.sizeOf(context).height * 0.5,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.10),
                    borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(9999),
                    ),
                  ),
                ),
              ),
              Center(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  shrinkWrap: true,
                  children: [
                    SizedBox(height: 16.0.h),
                    Text(
                      AppLocalizations.of(context)!.appName,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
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
                        child: const SignUpCard(),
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
                                '${AppLocalizations.of(context)!.alreadyHaveAnAccount} ',
                          ),
                          TextSpan(
                            text: AppLocalizations.of(context)!.signIn,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                context.goNamed(AuthRouteName.signIn);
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
            ],
          ),
        ),
      ),
    );
  }
}
