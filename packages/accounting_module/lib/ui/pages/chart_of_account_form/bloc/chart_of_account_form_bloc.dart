import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_event.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_mode.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class ChartOfAccountFormBloc
    extends Bloc<ChartOfAccountFormEvent, ChartOfAccountFormState> {
  ChartOfAccountFormBloc({
    required ChartOfAccountsService chartOfAccountsService,
    required ChartOfAccountFormConfig config,
  }) : _chartOfAccountsService = chartOfAccountsService,
       super(ChartOfAccountFormState(mode: config.mode)) {
    on<InitializeChartOfAccountFormEvent>(_onInitialize);
    on<RetryLoadParentAccountsEvent>(_onRetryLoadParentAccounts);
    on<AccountTypeChangedEvent>(_onAccountTypeChanged);
    on<ParentAccountQueryChangedEvent>(_onParentAccountQueryChanged);
    on<ParentAccountSelectedEvent>(_onParentAccountSelected);
    on<SubmitChartOfAccountFormEvent>(_onSubmit);
    on<ImportChartOfAccountsFromExcelEvent>(_onImportFromExcel);
    on<SearchParentAccountsEvent>(_onSearchParentAccounts);
    on<ClearParentAccountQueryEvent>(_onClearParentAccountQuery);
    add(InitializeChartOfAccountFormEvent(config: config));
  }

  final ChartOfAccountsService _chartOfAccountsService;
  final TextEditingController customCodeController = TextEditingController();
  final TextEditingController accountNameController = TextEditingController();
  final TextEditingController parentAccountController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    customCodeController.dispose();
    accountNameController.dispose();
    parentAccountController.dispose();
    return super.close();
  }

  Future<void> _onInitialize(
    InitializeChartOfAccountFormEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed) return;

    final ChartOfAccount? sourceAccount = event.config.chartOfAccount;
    final ChartOfAccount? initialParentAccount = switch (event.config.mode) {
      ChartOfAccountFormMode.create => null,
      ChartOfAccountFormMode.edit => sourceAccount?.parentAccount,
      ChartOfAccountFormMode.addSubaccount => sourceAccount,
    };
    final AccountType? initialAccountType = switch (event.config.mode) {
      ChartOfAccountFormMode.create => null,
      ChartOfAccountFormMode.edit => sourceAccount?.accountType,
      ChartOfAccountFormMode.addSubaccount => sourceAccount?.accountType,
    };

    customCodeController.text = event.config.mode == ChartOfAccountFormMode.edit
        ? sourceAccount?.customCode ?? ''
        : '';
    accountNameController.text =
        event.config.mode == ChartOfAccountFormMode.edit
        ? sourceAccount?.name ?? ''
        : '';
    parentAccountController.text = initialParentAccount == null
        ? ''
        : _accountLabel(initialParentAccount);
    emit(
      state.copyWith(
        mode: event.config.mode,
        sourceAccount: Optional.of(sourceAccount),
        selectedParentAccount: Optional.of(initialParentAccount),
        selectedAccountType: Optional.of(initialAccountType),
        parentAccountQuery: parentAccountController.text,
        failure: Optional.empty(),
      ),
    );
  }

  Future<void> _onRetryLoadParentAccounts(
    RetryLoadParentAccountsEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    await _loadParentAccounts(emit);
  }

  void _onAccountTypeChanged(
    AccountTypeChangedEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) {
    final ChartOfAccount? selectedParentAccount = state.selectedParentAccount;
    final bool shouldClearSelectedParent =
        !state.isParentLocked &&
        event.accountType != null &&
        selectedParentAccount != null &&
        selectedParentAccount.accountType != event.accountType;

    if (shouldClearSelectedParent) {
      parentAccountController.clear();
    }

    final String nextQuery = shouldClearSelectedParent
        ? ''
        : parentAccountController.text;
    final ChartOfAccount? nextSelectedParent = shouldClearSelectedParent
        ? null
        : selectedParentAccount;

    emit(
      state.copyWith(
        selectedAccountType: event.accountType == null
            ? Optional.empty()
            : Optional.of(event.accountType),
        selectedParentAccount: nextSelectedParent == null
            ? Optional.empty()
            : Optional.of(nextSelectedParent),
        parentAccountQuery: nextQuery,
        filteredParentAccounts: _filterParentAccounts(
          accounts: state.availableParentAccounts,
          query: nextQuery,
          accountType: event.accountType,
          excludedCode: state.sourceAccount?.code,
        ),
      ),
    );
  }

  void _onParentAccountQueryChanged(
    ParentAccountQueryChangedEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) {
    if (state.isParentLocked) return;

    emit(
      state.copyWith(
        parentAccountQuery: event.query,
        selectedParentAccount: Optional.empty(),
        filteredParentAccounts: _filterParentAccounts(
          accounts: state.availableParentAccounts,
          query: event.query,
          accountType: state.selectedAccountType,
          excludedCode: state.sourceAccount?.code,
        ),
      ),
    );
  }

  void _onParentAccountSelected(
    ParentAccountSelectedEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) {
    final ChartOfAccount? account = event.account;
    final String label = account == null ? '' : _accountLabel(account);
    parentAccountController.text = label;

    emit(
      state.copyWith(
        selectedParentAccount: account == null
            ? Optional.empty()
            : Optional.of(account),
        parentAccountQuery: label,
        filteredParentAccounts: _filterParentAccounts(
          accounts: state.availableParentAccounts,
          query: label,
          accountType: state.selectedAccountType,
          excludedCode: state.sourceAccount?.code,
        ),
      ),
    );
  }

  Future<void> _onSubmit(
    SubmitChartOfAccountFormEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Failure? failure;
    int submitFeedbackCount = state.submitFeedbackCount;
    try {
      emit(state.copyWith(isSubmitting: true, failure: Optional.of(failure)));
      final Either<Failure, ChartOfAccount> response = state.isEditMode
          ? await _chartOfAccountsService.update(
              code: state.sourceAccount!.code,
              name: accountNameController.text.trim(),
            )
          : await _chartOfAccountsService.save(
              customCode: customCodeController.text.trim(),
              name: accountNameController.text.trim(),
              type: state.selectedAccountType!,
              parentCustomCode: state.selectedParentAccount?.customCode,
            );

      response.fold((fail) => failure = fail, (account) {
        emit(state.copyWith(savedAccount: Optional.of(account)));
        submitFeedbackCount++;
      });
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'ChartOfAccountFormBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isSubmitting: false,
            failure: Optional.of(failure),
            submitFeedbackCount: submitFeedbackCount,
          ),
        );
      }
    }
  }

  Future<void> _onImportFromExcel(
    ImportChartOfAccountsFromExcelEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed) return;
    try {
      final FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xls', 'xlsx'],
        withData: true,
      );

      if (result == null || result.files.isEmpty) return;

      final PlatformFile file = result.files.first;
      final List<int>? bytes = file.bytes;
      if (bytes == null) return;

      emit(state.copyWith(isSubmitting: true, failure: Optional.empty()));

      final Either<Failure, Unit> response = await _chartOfAccountsService
          .importFromExcel(filename: file.name, bytes: bytes);

      response.fold(
        (fail) => emit(
          state.copyWith(isSubmitting: false, failure: Optional.of(fail)),
        ),
        (_) => emit(
          state.copyWith(
            isSubmitting: false,
            importFeedbackCount: state.importFeedbackCount + 1,
          ),
        ),
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'ChartOfAccountFormBloc',
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          failure: Optional.of(
            ServiceFailure(
              code: DirectoryError.blocError,
              error: e,
              message: e.toString(),
              stackTrace: stackTrace,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _onSearchParentAccounts(
    SearchParentAccountsEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed || state.isParentLocked) return;
    List<ChartOfAccount> filteredParentAccounts = [];
    Failure? failure;

    emit(
      state.copyWith(
        failure: Optional.empty(),
        isLoadingParentAccounts: true,
        filteredParentAccounts: filteredParentAccounts,
        selectedParentAccount: Optional.empty(),
      ),
    );

    try {
      final Either<Failure, List<ChartOfAccount>> response =
          await _chartOfAccountsService.getByCustomCodeOrName(
            searchTerm: parentAccountController.text,
            accountType: state.selectedAccountType,
          );
      response.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          filteredParentAccounts = data;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'ChartOfAccountFormBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoadingParentAccounts: false,
            failure: Optional.of(failure),
            filteredParentAccounts: filteredParentAccounts,
          ),
        );
      }
    }
  }

  Future<void> _onClearParentAccountQuery(
    ClearParentAccountQueryEvent event,
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed || state.isParentLocked) return;
    parentAccountController.clear();
    emit(
      state.copyWith(
        filteredParentAccounts: const <ChartOfAccount>[],
        selectedParentAccount: Optional.empty(),
      ),
    );
  }

  Future<void> _loadParentAccounts(
    Emitter<ChartOfAccountFormState> emit,
  ) async {
    if (isClosed) return;

    List<ChartOfAccount> parentAccounts = const <ChartOfAccount>[];
    Failure? failure;

    emit(
      state.copyWith(isLoadingParentAccounts: true, failure: Optional.empty()),
    );

    try {
      final Either<Failure, List<ChartOfAccount>> response =
          await _chartOfAccountsService.getParentAccounts();
      response.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          parentAccounts = data;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'ChartOfAccountFormBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoadingParentAccounts: false,
            failure: failure == null ? Optional.empty() : Optional.of(failure),
            availableParentAccounts: parentAccounts,
            filteredParentAccounts: _filterParentAccounts(
              accounts: parentAccounts,
              query: state.parentAccountQuery,
              accountType: state.selectedAccountType,
              excludedCode: state.sourceAccount?.code,
            ),
          ),
        );
      }
    }
  }

  List<ChartOfAccount> _filterParentAccounts({
    required List<ChartOfAccount> accounts,
    required String query,
    required AccountType? accountType,
    required String? excludedCode,
  }) {
    Iterable<ChartOfAccount> results = accounts.where(
      (account) => account.code != excludedCode,
    );

    if (accountType != null) {
      results = results.where((account) => account.accountType == accountType);
    }

    final String normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isNotEmpty) {
      results = results.where((account) {
        final String customCode = account.customCode.toLowerCase();
        final String code = account.code.toLowerCase();
        final String name = account.name.toLowerCase();
        return customCode.contains(normalizedQuery) ||
            code.contains(normalizedQuery) ||
            name.contains(normalizedQuery);
      });
    }

    final List<ChartOfAccount> filtered = results.toList()
      ..sort((left, right) => left.customCode.compareTo(right.customCode));
    return filtered;
  }

  String _accountLabel(ChartOfAccount account) {
    return '${account.customCode}  ${account.name}';
  }
}
