import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class ChartOfAccountsState extends Equatable {
  const ChartOfAccountsState({
    this.version = 0,
    this.isLoading = false,
    this.hasLoaded = false,
    this.failure,
    this.rootAccounts = const <ChartOfAccount>[],
    this.childrenByParentCode = const <String, List<ChartOfAccount>>{},
    this.expandedCodes = const <String>{},
    this.loadingCodes = const <String>{},
    this.loadedCodes = const <String>{},
    this.childFailures = const <String, Failure>{},
    this.visibleItems = const <ChartOfAccountVisibleItem>[],
    this.togglingActiveCodes = const <String>{},
    this.activeFormConfig,
    this.isFormDrawerOpen = false,
    this.formDrawerRequestId = 0,
    this.isSearchDrawerOpen = false,
    this.searchDrawerRequestId = 0,
  });

  final int version;
  final bool isLoading;
  final bool hasLoaded;
  final Failure? failure;
  final List<ChartOfAccount> rootAccounts;
  final Map<String, List<ChartOfAccount>> childrenByParentCode;
  final Set<String> expandedCodes;
  final Set<String> loadingCodes;
  final Set<String> loadedCodes;
  final Map<String, Failure> childFailures;
  final List<ChartOfAccountVisibleItem> visibleItems;
  final Set<String> togglingActiveCodes;
  final ChartOfAccountFormConfig? activeFormConfig;
  final bool isFormDrawerOpen;
  final int formDrawerRequestId;
  final bool isSearchDrawerOpen;
  final int searchDrawerRequestId;

  bool get hasData => rootAccounts.isNotEmpty;
  bool get isEmpty => hasLoaded && !isLoading && !hasData && failure == null;

  bool isExpanded(String accountCode) => expandedCodes.contains(accountCode);
  bool isLoadingChildren(String accountCode) =>
      loadingCodes.contains(accountCode);
  bool hasLoadedChildren(String accountCode) =>
      childrenByParentCode.containsKey(accountCode);
  List<ChartOfAccount> childrenFor(String accountCode) =>
      childrenByParentCode[accountCode] ?? const <ChartOfAccount>[];
  Failure? childFailureFor(String accountCode) => childFailures[accountCode];
  bool isTogglingActive(String accountCode) =>
      togglingActiveCodes.contains(accountCode);

  ChartOfAccountsState copyWith({
    int? version,
    bool? isLoading,
    bool? hasLoaded,
    Optional<Failure?>? failure,
    bool clearFailure = false,
    List<ChartOfAccount>? rootAccounts,
    Map<String, List<ChartOfAccount>>? childrenByParentCode,
    Set<String>? expandedCodes,
    Set<String>? loadingCodes,
    Set<String>? loadedCodes,
    Map<String, Failure>? childFailures,
    List<ChartOfAccountVisibleItem>? visibleItems,
    Set<String>? togglingActiveCodes,
    ChartOfAccountFormConfig? activeFormConfig,
    bool clearActiveFormConfig = false,
    bool? isFormDrawerOpen,
    int? formDrawerRequestId,
    bool? isSearchDrawerOpen,
    int? searchDrawerRequestId,
  }) {
    return ChartOfAccountsState(
      version: version ?? this.version + 1,
      isLoading: isLoading ?? this.isLoading,
      hasLoaded: hasLoaded ?? this.hasLoaded,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      rootAccounts: rootAccounts ?? this.rootAccounts,
      childrenByParentCode: childrenByParentCode ?? this.childrenByParentCode,
      expandedCodes: expandedCodes ?? this.expandedCodes,
      loadingCodes: loadingCodes ?? this.loadingCodes,
      loadedCodes: loadedCodes ?? this.loadedCodes,
      childFailures: childFailures ?? this.childFailures,
      visibleItems: visibleItems ?? this.visibleItems,
      togglingActiveCodes: togglingActiveCodes ?? this.togglingActiveCodes,
      activeFormConfig: clearActiveFormConfig
          ? null
          : activeFormConfig ?? this.activeFormConfig,
      isFormDrawerOpen: isFormDrawerOpen ?? this.isFormDrawerOpen,
      formDrawerRequestId: formDrawerRequestId ?? this.formDrawerRequestId,
      isSearchDrawerOpen: isSearchDrawerOpen ?? this.isSearchDrawerOpen,
      searchDrawerRequestId: searchDrawerRequestId ?? this.searchDrawerRequestId,
    );
  }

  @override
  List<Object?> get props => <Object?>[version];
}
