import 'package:accrue_directory/src/domain/entities/user_metadata.dart';
import 'package:accrue_directory/src/infrastructure/mappers/user_mapper.dart';

class UserMetadataMapper {
  const UserMetadataMapper._();

  static UserMetadata fromJson(Map<String, dynamic> json) {
    return UserMetadata(
      creationTimestamp: DateTime.parse(json['creationTimestamp'].toString()),
      lastRefreshTimestamp: DateTime.parse(
        json['lastRefreshTimestamp'].toString(),
      ),
      lastSignInTimestamp: DateTime.parse(
        json['lastSignInTimestamp'].toString(),
      ),
      user: json['user'] == null
          ? null
          : UserMapper.fromJson(json['user'] as Map<String, dynamic>),
      userId: json['userId'] as int,
    );
  }
}
