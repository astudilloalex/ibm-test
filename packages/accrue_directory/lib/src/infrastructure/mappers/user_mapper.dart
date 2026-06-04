import 'package:accrue_directory/src/domain/entities/user.dart';
import 'package:accrue_directory/src/infrastructure/mappers/person_mapper.dart';
import 'package:accrue_directory/src/infrastructure/mappers/user_metadata_mapper.dart';

class UserMapper {
  const UserMapper._();

  static User fromJson(Map<String, dynamic> json) {
    return User(
      code: json['code'] as String,
      disabled: json['disabled'] as bool,
      displayName: json['displayName'] as String?,
      email: json['email'] as String?,
      emailVerified: json['emailVerified'] as bool,
      id: json['id'] as int,
      metadata: json['metadata'] == null
          ? null
          : UserMetadataMapper.fromJson(
              json['metadata'] as Map<String, dynamic>,
            ),
      password: json['password'] as String?,
      person: json['person'] == null
          ? null
          : PersonMapper.fromJson(json['person'] as Map<String, dynamic>),
      phoneNumber: json['phoneNumber'] as String?,
      photoURL: json['photoURL'] as String?,
      username: json['username'] as String?,
    );
  }
}
