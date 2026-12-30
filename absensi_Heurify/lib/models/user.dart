import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required final String id,
    required final String employeeId,
    required final String email,
    required final String name,
    required final String role,
    @Default(false) final bool isBiometricEnabled,
    required final DateTime createdAt,
  }) = _User;

  factory User.fromJson(final Map<String, dynamic> json) => _$UserFromJson(json);
}
