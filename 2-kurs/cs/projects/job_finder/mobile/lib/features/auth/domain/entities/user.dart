import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

enum UserRole {
  candidate,
  employer,
  admin;

  static UserRole parse(String value) =>
      UserRole.values.firstWhere((r) => r.name == value, orElse: () => UserRole.candidate);
}

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String username,
    required UserRole role,
  }) = _User;
}
