import 'package:accrue_directory/src/domain/entities/person.dart';
import 'package:accrue_directory/src/domain/entities/user_metadata.dart';

class User {
  const User({
    this.id = 0,
    this.code = '',
    this.username,
    this.displayName,
    this.email,
    this.password,
    this.emailVerified = false,
    this.photoURL,
    this.phoneNumber,
    this.disabled = false,
    this.person,
    this.metadata,
  });

  final int id;
  final String code;
  final String? username;
  final String? displayName;
  final String? email;
  final String? password;
  final bool emailVerified;
  final String? photoURL;
  final String? phoneNumber;
  final bool disabled;
  final Person? person;
  final UserMetadata? metadata;

  User copyWith({
    int? id,
    String? code,
    String? username,
    String? displayName,
    String? email,
    String? password,
    bool? emailVerified,
    String? photoURL,
    String? phoneNumber,
    bool? disabled,
    Person? person,
    UserMetadata? metadata,
  }) {
    return User(
      id: id ?? this.id,
      code: code ?? this.code,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      password: password ?? this.password,
      emailVerified: emailVerified ?? this.emailVerified,
      photoURL: photoURL ?? this.photoURL,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      disabled: disabled ?? this.disabled,
      person: person ?? this.person,
      metadata: metadata ?? this.metadata,
    );
  }
}
