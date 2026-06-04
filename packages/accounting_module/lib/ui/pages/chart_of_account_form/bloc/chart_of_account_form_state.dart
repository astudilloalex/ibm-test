import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_mode.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class ChartOfAccountFormState extends Equatable {
  const ChartOfAccountFormState({
    this.version = 0,
    this.mode = ChartOfAccountFormMode.create,
    this.sourceAccount,
    this.isLoadingParentAccounts = false,
    this.isSubmitting = false,
    this.failure,
    this.availableParentAccounts = const <ChartOfAccount>[],
    this.filteredParentAccounts = const <ChartOfAccount>[],
    this.selectedParentAccount,
    this.selectedAccountType,
    this.parentAccountQuery = '',
    this.submitFeedbackCount = 0,
    this.importFeedbackCount = 0,
    this.savedAccount,
  });

  final int version;
  final ChartOfAccountFormMode mode;
  final ChartOfAccount? sourceAccount;
  final bool isLoadingParentAccounts;
  final bool isSubmitting;
  final Failure? failure;
  final List<ChartOfAccount> availableParentAccounts;
  final List<ChartOfAccount> filteredParentAccounts;
  final ChartOfAccount? selectedParentAccount;
  final AccountType? selectedAccountType;
  final String parentAccountQuery;
  final int submitFeedbackCount;
  final int importFeedbackCount;
  final ChartOfAccount? savedAccount;

  bool get isEditMode => mode == ChartOfAccountFormMode.edit;
  bool get isAddSubaccountMode => mode == ChartOfAccountFormMode.addSubaccount;
  bool get isParentLocked => isAddSubaccountMode || isEditMode;
  bool get isAccountTypeLocked => isAddSubaccountMode || isEditMode;
  bool get showParentSuggestions =>
      !isParentLocked && selectedParentAccount == null;

  ChartOfAccountFormState copyWith({
    int? version,
    ChartOfAccountFormMode? mode,
    Optional<ChartOfAccount?>? sourceAccount,
    bool? isLoadingParentAccounts,
    bool? isSubmitting,
    Optional<Failure?>? failure,
    List<ChartOfAccount>? availableParentAccounts,
    List<ChartOfAccount>? filteredParentAccounts,
    Optional<ChartOfAccount?>? selectedParentAccount,
    Optional<AccountType?>? selectedAccountType,
    String? parentAccountQuery,
    int? submitFeedbackCount,
    int? importFeedbackCount,
    Optional<ChartOfAccount?>? savedAccount,
  }) {
    return ChartOfAccountFormState(
      version: version ?? this.version + 1,
      mode: mode ?? this.mode,
      sourceAccount: sourceAccount == null
          ? this.sourceAccount
          : sourceAccount.isPresent
          ? sourceAccount.value
          : null,
      isLoadingParentAccounts:
          isLoadingParentAccounts ?? this.isLoadingParentAccounts,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      availableParentAccounts:
          availableParentAccounts ?? this.availableParentAccounts,
      filteredParentAccounts:
          filteredParentAccounts ?? this.filteredParentAccounts,
      selectedParentAccount: selectedParentAccount == null
          ? this.selectedParentAccount
          : selectedParentAccount.isPresent
          ? selectedParentAccount.value
          : null,
      selectedAccountType: selectedAccountType == null
          ? this.selectedAccountType
          : selectedAccountType.isPresent
          ? selectedAccountType.value
          : null,
      parentAccountQuery: parentAccountQuery ?? this.parentAccountQuery,
      submitFeedbackCount: submitFeedbackCount ?? this.submitFeedbackCount,
      importFeedbackCount: importFeedbackCount ?? this.importFeedbackCount,
      savedAccount: savedAccount == null
          ? this.savedAccount
          : savedAccount.isPresent
          ? savedAccount.value
          : null,
    );
  }

  @override
  List<Object?> get props => <Object?>[version];
}
