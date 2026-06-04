import 'package:accrue_core/accrue_core.dart';

abstract class AuthRouteName {
  const AuthRouteName._();

  static const String signIn = AccrueRouteName.signIn;
  static const String signUp = AccrueRouteName.signUp;
}

abstract class AuthRoutePath {
  const AuthRoutePath._();

  static const String signIn = AccrueRoutePath.signIn;
  static const String signUp = AccrueRoutePath.signUp;
}
