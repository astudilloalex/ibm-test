import 'dart:async';

import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_state.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class ChartOfAccountsBloc
    extends Bloc<ChartOfAccountsEvent, ChartOfAccountsState> {
  ChartOfAccountsBloc({required ChartOfAccountsService chartOfAccountsService})
    : _chartOfAccountsService = chartOfAccountsService,
      super(const ChartOfAccountsState()) {
    on<InitChartOfAccountsEvent>(_onInitChartOfAccountsEvent);
    on<ToggleChartAccountNodeEvent>(_onToggleChartAccountNodeEvent);
    on<ToggleActiveChartAccountEvent>(_onToggleActiveChartAccountEvent);
    on<OpenChartOfAccountFormDrawerEvent>(_onOpenChartOfAccountFormDrawerEvent);
    on<ChartOfAccountFormDrawerChangedEvent>(
      _onChartOfAccountFormDrawerChangedEvent,
    );
    on<OpenChartOfAccountsSearchDrawerEvent>(
      _onOpenChartOfAccountsSearchDrawerEvent,
    );
    on<ChartOfAccountsSearchDrawerChangedEvent>(
      _onChartOfAccountsSearchDrawerChangedEvent,
    );
    on<ChartAccountSavedEvent>(_onChartAccountSavedEvent);
    add(const InitChartOfAccountsEvent());
  }

  final ChartOfAccountsService _chartOfAccountsService;

  /// Initializes bloc with root accounts.
  Future<void> _onInitChartOfAccountsEvent(
    InitChartOfAccountsEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) async {
    if (isClosed) return;
    List<ChartOfAccount> accounts = [];
    Failure? failure;
    List<ChartOfAccountVisibleItem> visibleItems = [];
    try {
      emit(
        state.copyWith(
          isLoading: true,
          rootAccounts: accounts,
          failure: Optional.of(failure),
          visibleItems: visibleItems,
        ),
      );
      final Either<Failure, List<ChartOfAccount>> response =
          await _chartOfAccountsService.getParentAccounts();
      response.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          accounts = data;
        },
      );
      if (failure != null) return;
      visibleItems = _buildVisibleItems(
        rootAccounts: accounts,
        childrenByParentCode: const {},
        expandedCodes: const {},
        loadingCodes: const {},
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            failure: Optional.of(failure),
            rootAccounts: accounts,
            visibleItems: visibleItems,
          ),
        );
      }
    }
  }

  Future<void> _onToggleChartAccountNodeEvent(
    ToggleChartAccountNodeEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) async {
    // Get the account from the visible items.
    final ChartOfAccount chartOfAccount = state.visibleItems
        .firstWhere((item) => item.chartOfAccount.code == event.accountCode)
        .chartOfAccount;
    if (!chartOfAccount.hasChildren) return;
    final code = chartOfAccount.code;
    final isExpanded = state.expandedCodes.contains(code);
    final isLoaded = state.loadedCodes.contains(code);
    final isLoading = state.loadingCodes.contains(code);
    // If the account is loading or the bloc is closed, do nothing.
    if (isLoading || isClosed) return;
    // If the account is expanded, collapse it.
    if (isExpanded) {
      final Set<String> newExpanded = Set<String>.from(state.expandedCodes)
        ..remove(code);
      emit(
        state.copyWith(
          expandedCodes: newExpanded,
          visibleItems: _buildVisibleItems(
            rootAccounts: state.rootAccounts,
            childrenByParentCode: state.childrenByParentCode,
            expandedCodes: newExpanded,
            loadingCodes: state.loadingCodes,
          ),
        ),
      );
      return;
    }
    // If the account is loaded but not expanded, expand it.
    if (isLoaded) {
      final Set<String> newExpanded = Set<String>.from(state.expandedCodes)
        ..add(code);
      emit(
        state.copyWith(
          expandedCodes: newExpanded,
          visibleItems: _buildVisibleItems(
            rootAccounts: state.rootAccounts,
            childrenByParentCode: state.childrenByParentCode,
            expandedCodes: newExpanded,
            loadingCodes: state.loadingCodes,
          ),
        ),
      );
      return;
    }

    // Load the children of the account.
    final Set<String> newLoading = Set<String>.from(state.loadingCodes)
      ..add(code);
    Map<String, Failure> childFailures = Map<String, Failure>.from(
      state.childFailures,
    )..remove(code);
    emit(
      state.copyWith(
        loadingCodes: newLoading,
        childFailures: childFailures,
        visibleItems: _buildVisibleItems(
          rootAccounts: state.rootAccounts,
          childrenByParentCode: state.childrenByParentCode,
          expandedCodes: state.expandedCodes,
          loadingCodes: newLoading,
        ),
      ),
    );

    List<ChartOfAccount> children = [];
    Map<String, List<ChartOfAccount>> childrenByParentCode = {};
    final Set<String> newLoaded = Set<String>.from(state.loadedCodes);
    final Set<String> newExpanded = Set<String>.from(state.expandedCodes);
    // Try to load the children of the account.
    try {
      final Either<Failure, List<ChartOfAccount>> response =
          await _chartOfAccountsService.getChildren(parentCode: code);
      response.fold(
        (fail) {
          childFailures = Map<String, Failure>.from(state.childFailures)
            ..[code] = fail;
          newLoading.remove(code);
        },
        (data) {
          children = data;
          newLoaded.add(code);
          childrenByParentCode = Map<String, List<ChartOfAccount>>.from(
            state.childrenByParentCode,
          )..[code] = children;
          newExpanded.add(code);
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            loadingCodes: state.loadingCodes..remove(code),
            loadedCodes: newLoaded,
            childrenByParentCode: childrenByParentCode,
            expandedCodes: newExpanded,
            childFailures: childFailures,
            visibleItems: _buildVisibleItems(
              rootAccounts: state.rootAccounts,
              childrenByParentCode: childrenByParentCode,
              expandedCodes: newExpanded,
              loadingCodes: newLoading,
            ),
          ),
        );
      }
    }
  }

  /// Handles toggling the active status of a chart of account.
  Future<void> _onToggleActiveChartAccountEvent(
    ToggleActiveChartAccountEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) async {
    if (isClosed) return;
    final String code = event.accountCode;
    // If already toggling, ignore.
    if (state.togglingActiveCodes.contains(code)) return;

    Failure? failure;
    List<ChartOfAccount> rootAccounts = state.rootAccounts;
    Map<String, List<ChartOfAccount>> childrenByParentCode =
        state.childrenByParentCode;
    List<ChartOfAccountVisibleItem> visibleItems = state.visibleItems;

    try {
      // Mark as toggling.
      emit(
        state.copyWith(
          togglingActiveCodes: Set<String>.from(state.togglingActiveCodes)
            ..add(code),
        ),
      );

      final Either<Failure, ChartOfAccount> response =
          await _chartOfAccountsService.toggleActive(
            code: code,
            includeChildren: event.includeChildren,
          );

      response.fold(
        (fail) {
          failure = fail;
        },
        (updatedAccount) {
          final bool newActive = updatedAccount.active;

          // Update root accounts if the toggled account is a root.
          rootAccounts = state.rootAccounts.map((account) {
            if (account.code == code) {
              return account.copyWith(active: newActive);
            }
            return account;
          }).toList();

          // Update children maps.
          childrenByParentCode = Map<String, List<ChartOfAccount>>.from(
            state.childrenByParentCode,
          );

          // Update the toggled account itself in any parent's children list.
          for (final entry in childrenByParentCode.entries) {
            childrenByParentCode[entry.key] = entry.value.map((child) {
              if (child.code == code) {
                return child.copyWith(active: newActive);
              }
              return child;
            }).toList();
          }

          // If deactivating or includeChildren is true, cascade to children.
          if (!newActive || event.includeChildren) {
            _updateChildrenActiveRecursive(
              childrenByParentCode,
              code,
              newActive,
            );
          }

          visibleItems = _buildVisibleItems(
            rootAccounts: rootAccounts,
            childrenByParentCode: childrenByParentCode,
            expandedCodes: state.expandedCodes,
            loadingCodes: state.loadingCodes,
          );
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            failure: Optional.of(failure),
            rootAccounts: rootAccounts,
            childrenByParentCode: childrenByParentCode,
            visibleItems: visibleItems,
            togglingActiveCodes: Set<String>.from(state.togglingActiveCodes)
              ..remove(code),
          ),
        );
      }
    }
  }

  void _onOpenChartOfAccountFormDrawerEvent(
    OpenChartOfAccountFormDrawerEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) {
    emit(
      state.copyWith(
        activeFormConfig: event.config,
        formDrawerRequestId: state.isFormDrawerOpen
            ? state.formDrawerRequestId
            : state.formDrawerRequestId + 1,
      ),
    );
  }

  void _onChartOfAccountFormDrawerChangedEvent(
    ChartOfAccountFormDrawerChangedEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) {
    emit(
      state.copyWith(
        isFormDrawerOpen: event.isOpened,
        clearActiveFormConfig: !event.isOpened,
      ),
    );
  }

  void _onOpenChartOfAccountsSearchDrawerEvent(
    OpenChartOfAccountsSearchDrawerEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) {
    emit(
      state.copyWith(
        isSearchDrawerOpen: true,
        searchDrawerRequestId: state.isSearchDrawerOpen
            ? state.searchDrawerRequestId
            : state.searchDrawerRequestId + 1,
      ),
    );
  }

  void _onChartOfAccountsSearchDrawerChangedEvent(
    ChartOfAccountsSearchDrawerChangedEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) {
    emit(state.copyWith(isSearchDrawerOpen: event.isOpened));
  }

  void _onChartAccountSavedEvent(
    ChartAccountSavedEvent event,
    Emitter<ChartOfAccountsState> emit,
  ) {
    if (isClosed) return;
    final ChartOfAccount savedAccount = event.account;
    final List<ChartOfAccount> newRootAccounts = List.from(state.rootAccounts);
    final Map<String, List<ChartOfAccount>> newChildrenMap =
        Map<String, List<ChartOfAccount>>.from(state.childrenByParentCode);

    bool wasUpdated = false;

    // Check if it's an update to an existing root account
    for (int i = 0; i < newRootAccounts.length; i++) {
      if (newRootAccounts[i].code == savedAccount.code) {
        newRootAccounts[i] = savedAccount;
        wasUpdated = true;
        break;
      }
    }

    // Check if it's an update to a child account
    if (!wasUpdated) {
      for (final entry in newChildrenMap.entries) {
        final List<ChartOfAccount> list = List.from(entry.value);
        final int idx = list.indexWhere((c) => c.code == savedAccount.code);
        if (idx != -1) {
          list[idx] = savedAccount;
          newChildrenMap[entry.key] = list;
          wasUpdated = true;
          break;
        }
      }
    }

    // If it wasn't updated, it's a newly created account
    if (!wasUpdated) {
      if (savedAccount.parentAccount == null) {
        newRootAccounts.add(savedAccount);
        newRootAccounts.sort((a, b) => a.customCode.compareTo(b.customCode));
      } else {
        final String parentCode = savedAccount.parentAccount!.code;

        // If parent children list is already loaded
        if (newChildrenMap.containsKey(parentCode)) {
          final List<ChartOfAccount> list = List.from(
            newChildrenMap[parentCode]!,
          );
          list.add(savedAccount);
          list.sort((a, b) => a.customCode.compareTo(b.customCode));
          newChildrenMap[parentCode] = list;
        }

        // We also need to update the parent account's hasChildren to true
        // It could be in rootAccounts or newChildrenMap
        bool parentFound = false;
        for (int i = 0; i < newRootAccounts.length; i++) {
          if (newRootAccounts[i].code == parentCode) {
            newRootAccounts[i] = newRootAccounts[i].copyWith(hasChildren: true);
            parentFound = true;
            break;
          }
        }
        if (!parentFound) {
          for (final entry in newChildrenMap.entries) {
            final List<ChartOfAccount> list = List.from(entry.value);
            final int idx = list.indexWhere((c) => c.code == parentCode);
            if (idx != -1) {
              list[idx] = list[idx].copyWith(hasChildren: true);
              newChildrenMap[entry.key] = list;
              break;
            }
          }
        }
      }
    }

    emit(
      state.copyWith(
        rootAccounts: newRootAccounts,
        childrenByParentCode: newChildrenMap,
        visibleItems: _buildVisibleItems(
          rootAccounts: newRootAccounts,
          childrenByParentCode: newChildrenMap,
          expandedCodes: state.expandedCodes,
          loadingCodes: state.loadingCodes,
        ),
      ),
    );
  }

  /// Recursively updates the active status of all children for a given code.
  void _updateChildrenActiveRecursive(
    Map<String, List<ChartOfAccount>> childrenByParentCode,
    String parentCode,
    bool active,
  ) {
    final List<ChartOfAccount>? children = childrenByParentCode[parentCode];
    if (children == null) return;
    childrenByParentCode[parentCode] = children.map((child) {
      return child.copyWith(active: active);
    }).toList();
    for (final child in childrenByParentCode[parentCode]!) {
      _updateChildrenActiveRecursive(childrenByParentCode, child.code, active);
    }
  }

  /// Builds the list of visible items from the chart of accounts.
  List<ChartOfAccountVisibleItem> _buildVisibleItems({
    required List<ChartOfAccount> rootAccounts,
    required Map<String, List<ChartOfAccount>> childrenByParentCode,
    required Set<String> expandedCodes,
    required Set<String> loadingCodes,
  }) {
    final List<ChartOfAccountVisibleItem> visibleItems = [];
    void addAccount(ChartOfAccount account, int depth) {
      final String code = account.code;
      final bool isExpanded = expandedCodes.contains(code);
      final bool isLoading = loadingCodes.contains(code);
      visibleItems.add(
        ChartOfAccountVisibleItem(
          chartOfAccount: account,
          depth: depth,
          isExpanded: isExpanded,
          isLoadingChildren: isLoading,
          hasError: state.childFailures[code] != null,
        ),
      );
      if (isExpanded) {
        final List<ChartOfAccount> children = childrenByParentCode[code] ?? [];
        for (final child in children) {
          addAccount(child, depth + 1);
        }
      }
    }

    for (final root in rootAccounts) {
      addAccount(root, 0);
    }

    return visibleItems;
  }
}
