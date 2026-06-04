import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';

/// Singleton provider that holds the current [AuthSession] in memory.
///
/// This is the single source of truth for the authenticated user across
/// all modules. It is updated only when a successful sign-in or
/// refresh token occurs.
///
/// Usage:
/// ```dart
/// final user = GetIt.instance<AuthSessionProvider>().currentUser;
/// ```
class AuthSessionProvider {
  /// The current authentication session, or `null` if not authenticated.
  AuthSession? currentSession;

  /// The currently authenticated user, or `null` if not authenticated.
  User? get currentUser => currentSession?.user;

  /// Clears the current session (e.g., on sign-out).
  void clear() {
    currentSession = null;
  }
}
