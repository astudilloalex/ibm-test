class ChartOfAccountsTableColumns {
  const ChartOfAccountsTableColumns({
    required this.codeFlex,
    required this.nameFlex,
    required this.typeFlex,
    required this.levelFlex,
    required this.statusFlex,
    required this.actionsFlex,
    required this.horizontalPadding,
    required this.rowHeight,
    required this.indentSize,
  });

  const ChartOfAccountsTableColumns.tablet()
    : codeFlex = 16,
      nameFlex = 36,
      typeFlex = 14,
      levelFlex = 10,
      statusFlex = 10,
      actionsFlex = 10,
      horizontalPadding = 16,
      rowHeight = 42,
      indentSize = 12;

  const ChartOfAccountsTableColumns.desktop()
    : codeFlex = 14,
      nameFlex = 40,
      typeFlex = 14,
      levelFlex = 10,
      statusFlex = 10,
      actionsFlex = 10,
      horizontalPadding = 18,
      rowHeight = 42,
      indentSize = 16;

  final int codeFlex;
  final int nameFlex;
  final int typeFlex;
  final int levelFlex;
  final int statusFlex;
  final int actionsFlex;
  final double horizontalPadding;
  final double rowHeight;
  final double indentSize;
}
