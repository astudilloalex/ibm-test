class Country {
  const Country({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    this.dialInCodes = const <String>[],
  });

  final int id;
  final String code;
  final String name;
  final String? description;
  final List<String> dialInCodes;

  Country copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    List<String>? dialInCodes,
  }) {
    return Country(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      dialInCodes: dialInCodes ?? this.dialInCodes,
    );
  }
}
