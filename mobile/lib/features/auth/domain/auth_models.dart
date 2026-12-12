import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

enum UserRole {
  @JsonValue('CUSTOMER')
  customer,
  @JsonValue('OWNER')
  owner,
}

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String email,
    required String displayName,
    required UserRole role,
    required String locale,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// What the app keeps after logging in. It matches the backend's token response, so it can be stored as is.
@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String accessToken,
    required String refreshToken,
    required User user,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, dynamic> json) => _$AuthSessionFromJson(json);
}
