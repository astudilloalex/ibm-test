import 'package:accrue_directory/accrue_directory.dart';

class ChartOfAccountVisibleItem {
  const ChartOfAccountVisibleItem({
    required this.chartOfAccount,
    required this.depth,
    required this.isExpanded,
    required this.isLoadingChildren,
    required this.hasError,
  });

  final ChartOfAccount chartOfAccount;
  final int depth;
  final bool isExpanded;
  final bool isLoadingChildren;
  final bool hasError;

  ChartOfAccountVisibleItem copyWith({
    ChartOfAccount? chartOfAccount,
    int? depth,
    bool? isExpanded,
    bool? isLoadingChildren,
    bool? hasError,
  }) {
    return ChartOfAccountVisibleItem(
      chartOfAccount: chartOfAccount ?? this.chartOfAccount,
      depth: depth ?? this.depth,
      isExpanded: isExpanded ?? this.isExpanded,
      isLoadingChildren: isLoadingChildren ?? this.isLoadingChildren,
      hasError: hasError ?? this.hasError,
    );
  }
}
