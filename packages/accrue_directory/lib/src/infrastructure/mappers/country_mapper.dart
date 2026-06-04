import 'package:accrue_directory/src/domain/entities/country.dart';

class CountryMapper {
  const CountryMapper._();

  static Country fromJson(Map<String, dynamic> json) {
    return Country(
      code: json['code'] as String,
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      dialInCodes: json['dialInCodes'] == null
          ? const <String>[]
          : (json['dialInCodes'] as List<dynamic>)
                .map((e) => e as String)
                .toList(),
    );
  }
}
