import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';

class AuthSessionMapper {
  const AuthSessionMapper._();

  static AuthSession fromJson(Map<String, dynamic> json) {
    return AuthSession(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      tokenType: json['tokenType'] as String,
      expiresIn: json['expiresIn'] as int,
      user: UserMapper.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
