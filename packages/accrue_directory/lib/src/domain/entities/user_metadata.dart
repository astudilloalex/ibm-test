import 'package:accrue_directory/src/domain/entities/user.dart';

class UserMetadata {
  const UserMetadata({
    required this.userId,
    this.user,
    required this.creationTimestamp,
    this.lastRefreshTimestamp,
    this.lastSignInTimestamp,
  });

  final int userId;
  final User? user;
  final DateTime creationTimestamp;
  final DateTime? lastRefreshTimestamp;
  final DateTime? lastSignInTimestamp;

  UserMetadata copyWith({
    int? userId,
    User? user,
    DateTime? creationTimestamp,
    DateTime? lastRefreshTimestamp,
    DateTime? lastSignInTimestamp,
  }) {
    return UserMetadata(
      userId: userId ?? this.userId,
      user: user ?? this.user,
      creationTimestamp: creationTimestamp ?? this.creationTimestamp,
      lastRefreshTimestamp: lastRefreshTimestamp ?? this.lastRefreshTimestamp,
      lastSignInTimestamp: lastSignInTimestamp ?? this.lastSignInTimestamp,
    );
  }
}
