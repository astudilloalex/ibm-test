class Currency {
  const Currency({
    required this.id,
    required this.code,
    required this.name,
    required this.symbol,
    required this.active,
    required this.creationDate,
    required this.updateDate,
  });

  final int id;
  final String code;
  final String name;
  final String symbol;
  final bool active;
  final DateTime creationDate;
  final DateTime updateDate;

  Currency copyWith({
    int? id,
    String? code,
    String? name,
    String? symbol,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
  }) {
    return Currency(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      symbol: symbol ?? this.symbol,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
    );
  }
}
