import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/application/subscription_plan_service.dart';
import 'package:subscription_module/src/application/subscription_service.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_event.dart';
import 'package:subscription_module/ui/pages/subscription_plans/bloc/subscription_plans_state.dart';

class SubscriptionPlansBloc
    extends Bloc<SubscriptionPlansEvent, SubscriptionPlansState> {
  SubscriptionPlansBloc({
    required SubscriptionService subscriptionService,
    required SubscriptionPlanService subscriptionPlanService,
  }) : _subscriptionService = subscriptionService,
       _subscriptionPlanService = subscriptionPlanService,
       super(const SubscriptionPlansState()) {
    AppLogging.I.info('SubscriptionPlansBloc created', name: 'Bloc');
    on<InitSubscriptionPlansEvent>(_onInitSubscriptionPlansEvent);
    on<SelectPlanEvent>(_onSelectPlanEvent);
    on<ToggleBillingPeriodEvent>(_onToggleBillingPeriodEvent);
    add(const InitSubscriptionPlansEvent());
  }

  final SubscriptionService _subscriptionService;
  final SubscriptionPlanService _subscriptionPlanService;

  @override
  Future<void> close() {
    AppLogging.I.info('SubscriptionPlansBloc closed', name: 'Bloc');
    return super.close();
  }

  Future<void> _onInitSubscriptionPlansEvent(
    InitSubscriptionPlansEvent event,
    Emitter<SubscriptionPlansState> emit,
  ) async {
    if (isClosed) return;
    List<SubscriptionPlan> plans = [];
    Subscription? currentSubscription;
    Failure? failure;
    try {
      emit(
        state.copyWith(
          plans: plans,
          failure: Optional.of(failure),
          isLoading: true,
          currentSubscription: Optional.of(currentSubscription),
        ),
      );

      // Fetch plans
      final Either<Failure, List<SubscriptionPlan>> plansResponse =
          await _subscriptionPlanService.getAll();
      plansResponse.fold(
        (fail) {
          failure = fail.copyWith(canReload: true);
        },
        (data) {
          plans = data;
        },
      );

      // Fetch current subscription if plans loaded successfully
      if (failure == null) {
        final Either<Failure, Subscription?> subscriptionResponse =
            await _subscriptionService.getCurrentSubscription();
        subscriptionResponse.fold(
          (fail) {
            // Don't fail the whole page if subscription fails
            AppLogging.I.warning(
              'Failed to get current subscription',
              name: 'Bloc',
            );
          },
          (data) {
            currentSubscription = data;
          },
        );
      }
    } catch (e, stackTrace) {
      AppLogging.I.error(
        'Error initializing subscription plans',
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            plans: plans,
            isLoading: false,
            failure: Optional.of(failure),
            currentSubscription: Optional.of(currentSubscription),
          ),
        );
      }
    }
  }

  void _onSelectPlanEvent(
    SelectPlanEvent event,
    Emitter<SubscriptionPlansState> emit,
  ) {
    if (isClosed || state.selectedPlanCode == event.planCode) return;
    emit(state.copyWith(selectedPlanCode: Optional.of(event.planCode)));
  }

  void _onToggleBillingPeriodEvent(
    ToggleBillingPeriodEvent event,
    Emitter<SubscriptionPlansState> emit,
  ) {
    if (isClosed) return;
    emit(state.copyWith(isYearly: !state.isYearly));
  }
}
